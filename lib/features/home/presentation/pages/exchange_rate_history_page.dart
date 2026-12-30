import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/pagination/app_pagination_loading.dart';
import 'package:daftare/core/widgets/toast_notification.dart';
import 'package:daftare/features/home/presentation/bloc/exchange_rate/exchange_rate_bloc.dart';
import 'package:daftare/features/home/presentation/bloc/exchange_rate/exchange_rate_event.dart';
import 'package:daftare/features/home/presentation/bloc/exchange_rate/exchange_rate_state.dart';
import 'package:daftare/features/home/presentation/widgets/exchange_rate/exchange_rate_history_header.dart';
import 'package:daftare/features/home/presentation/widgets/exchange_rate/exchange_rate_history_list.dart';
import 'package:daftare/features/home/presentation/widgets/shared/home_load_error.dart';

void openExchangeRateHistory(BuildContext context) {
  final bloc = context.read<ExchangeRateBloc>();
  final navigator = Navigator.of(context);
  navigator.pop();
  navigator.push(
    MaterialPageRoute<void>(
      builder: (_) => BlocProvider.value(
        value: bloc,
        child: const ExchangeRateHistoryPage(),
      ),
    ),
  );
}

class ExchangeRateHistoryPage extends StatefulWidget {
  const ExchangeRateHistoryPage({super.key});

  @override
  State<ExchangeRateHistoryPage> createState() =>
      _ExchangeRateHistoryPageState();
}

class _ExchangeRateHistoryPageState extends State<ExchangeRateHistoryPage> {
  final _scrollController = ScrollController();
  String? _shownError;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    context
        .read<ExchangeRateBloc>()
        .add(const ExchangeRateHistoryRequested());
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    final fillsViewport = position.maxScrollExtent > 0;
    if (fillsViewport && position.pixels < position.maxScrollExtent * 0.9) {
      return;
    }
    context
        .read<ExchangeRateBloc>()
        .add(const ExchangeRateHistoryLoadMoreRequested());
  }

  void _loadMoreIfNeeded() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _onScroll();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<ExchangeRateBloc, ExchangeRateState>(
          listenWhen: (previous, current) {
            final failed = current.errorMessage != null &&
                current.errorMessage != previous.errorMessage;
            final pageChanged = current.history != previous.history ||
                current.hasMoreHistory != previous.hasMoreHistory ||
                current.isLoadingMore != previous.isLoadingMore;
            return failed || pageChanged;
          },
          listener: (context, state) {
            final message = state.errorMessage;
            if (message != null &&
                message.isNotEmpty &&
                message != _shownError) {
              _shownError = message;
              ToastificationUtil.error(message);
            }
            if (message == null) _shownError = null;
            if (state.hasMoreHistory &&
                !state.isLoadingMore &&
                state.errorMessage == null) {
              _loadMoreIfNeeded();
            }
          },
          builder: (context, state) {
            return ListView(
              controller: _scrollController,
              padding: const EdgeInsets.all(AppSizes.pageGutter),
              children: [
                ExchangeRateHistoryHeader(
                  onBack: () => Navigator.of(context).pop(),
                ),
                const SizedBox(height: 16),
                if (state.isLoadingHistory && state.history.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 48),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (state.history.isEmpty && state.errorMessage != null)
                  HomeLoadError(
                    message: state.errorMessage!,
                    onRetry: () => context
                        .read<ExchangeRateBloc>()
                        .add(const ExchangeRateHistoryRequested()),
                  )
                else ...[
                  ExchangeRateHistoryList(
                    history: state.history,
                    now: DateTime.now(),
                  ),
                  if (state.isLoadingMore) const AppPaginationLoading(),
                ],
              ],
            );
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }
}
