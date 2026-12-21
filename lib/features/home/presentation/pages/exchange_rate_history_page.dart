import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/features/home/presentation/bloc/exchange_rate/exchange_rate_bloc.dart';
import 'package:daftare/features/home/presentation/bloc/exchange_rate/exchange_rate_state.dart';
import 'package:daftare/features/home/presentation/widgets/exchange_rate/exchange_rate_history_header.dart';
import 'package:daftare/features/home/presentation/widgets/exchange_rate/exchange_rate_history_list.dart';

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

class ExchangeRateHistoryPage extends StatelessWidget {
  const ExchangeRateHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<ExchangeRateBloc, ExchangeRateState>(
          buildWhen: (previous, current) => previous.history != current.history,
          builder: (context, state) {
            return ListView(
              padding: const EdgeInsets.all(AppSizes.pageGutter),
              children: [
                ExchangeRateHistoryHeader(
                  onBack: () => Navigator.of(context).pop(),
                ),
                const SizedBox(height: 16),
                ExchangeRateHistoryList(
                  history: state.history,
                  now: DateTime.now(),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
