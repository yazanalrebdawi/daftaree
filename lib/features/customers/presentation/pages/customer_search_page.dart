import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/di/service_locator.dart';
import 'package:daftare/core/pagination/app_pagination_loading.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/core/widgets/app_bottom_sheet.dart';
import 'package:daftare/core/widgets/app_input.dart';
import 'package:daftare/core/widgets/toast_notification.dart';
import 'package:daftare/features/customers/data/models/customer_model.dart';
import 'package:daftare/features/customers/presentation/bloc/customer_details/customer_details_bloc.dart';
import 'package:daftare/features/customers/presentation/bloc/customer_details/customer_details_event.dart';
import 'package:daftare/features/customers/presentation/bloc/customer_search/customer_search_bloc.dart';
import 'package:daftare/features/customers/presentation/bloc/customer_search/customer_search_event.dart';
import 'package:daftare/features/customers/presentation/bloc/customer_search/customer_search_state.dart';
import 'package:daftare/features/customers/presentation/pages/customer_account_page.dart';
import 'package:daftare/features/customers/presentation/widgets/forms/receive_payment_form.dart';
import 'package:daftare/features/customers/presentation/widgets/list/customer_card.dart';
import 'package:daftare/features/customers/presentation/widgets/search/customer_search_header.dart';
import 'package:daftare/features/customers/presentation/widgets/shared/customers_load_error.dart';

Future<void> openCustomerSearch(BuildContext context) {
  return Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => BlocProvider(
        create: (_) => di<CustomerSearchBloc>(),
        child: const CustomerSearchPage(),
      ),
    ),
  );
}

class CustomerSearchPage extends StatefulWidget {
  const CustomerSearchPage({super.key});

  @override
  State<CustomerSearchPage> createState() => _CustomerSearchPageState();
}

class _CustomerSearchPageState extends State<CustomerSearchPage> {
  final _searchController = TextEditingController();
  final _searchFocus = FocusNode();
  final _scrollController = ScrollController();
  String? _shownError;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _searchFocus.requestFocus();
    });
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    final fillsViewport = position.maxScrollExtent > 0;
    if (fillsViewport && position.pixels < position.maxScrollExtent * 0.9) {
      return;
    }
    context
        .read<CustomerSearchBloc>()
        .add(const CustomerSearchLoadMoreRequested());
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
        child: BlocConsumer<CustomerSearchBloc, CustomerSearchState>(
          listenWhen: (previous, current) {
            final failed = current.errorMessage != null &&
                current.errorMessage != previous.errorMessage &&
                current.hasLoaded;
            final pageChanged = current.customers != previous.customers ||
                current.hasMore != previous.hasMore ||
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
            if (state.hasMore &&
                !state.isLoadingMore &&
                state.errorMessage == null) {
              _loadMoreIfNeeded();
            }
          },
          builder: (context, state) {
            return CustomerSearchContent(
              state: state,
              searchController: _searchController,
              searchFocus: _searchFocus,
              scrollController: _scrollController,
              onBack: () => Navigator.of(context).pop(),
              onSearchChanged: (value) => context
                  .read<CustomerSearchBloc>()
                  .add(CustomerSearchQueryChanged(value)),
              onRetry: () => context
                  .read<CustomerSearchBloc>()
                  .add(const CustomerSearchRetryRequested()),
              onCustomerTap: (customer) => _openAccount(context, customer),
              onRecordPayment: (customer) => _openPayment(context, customer),
            );
          },
        ),
      ),
    );
  }

  Future<void> _openAccount(
    BuildContext context,
    CustomerModel customer,
  ) async {
    await openCustomerAccount(context, customer.id);
    if (!context.mounted) return;
    context.read<CustomerSearchBloc>().add(const CustomerSearchRefreshed());
  }

  Future<void> _openPayment(
    BuildContext context,
    CustomerModel customer,
  ) async {
    final detailsBloc = di<CustomerDetailsBloc>()
      ..add(CustomerDetailsRequested(customer.id));
    await AppBottomSheet.show(
      context,
      title: AppStrings.recordPayment,
      subtitle: customer.name,
      child: BlocProvider.value(
        value: detailsBloc,
        child: ReceivePaymentForm(customer: customer),
      ),
    );
    await detailsBloc.close();
    if (!context.mounted) return;
    context.read<CustomerSearchBloc>().add(const CustomerSearchRefreshed());
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocus.dispose();
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }
}

class CustomerSearchContent extends StatelessWidget {
  const CustomerSearchContent({
    required this.state,
    required this.searchController,
    required this.searchFocus,
    required this.scrollController,
    required this.onBack,
    required this.onSearchChanged,
    required this.onRetry,
    required this.onCustomerTap,
    required this.onRecordPayment,
    super.key,
  });

  final CustomerSearchState state;
  final TextEditingController searchController;
  final FocusNode searchFocus;
  final ScrollController scrollController;
  final VoidCallback onBack;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onRetry;
  final ValueChanged<CustomerModel> onCustomerTap;
  final ValueChanged<CustomerModel> onRecordPayment;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSizes.pageGutter),
      child: Column(
        children: [
          CustomerSearchHeader(onBack: onBack),
          const SizedBox(height: 16),
          TextField(
            controller: searchController,
            focusNode: searchFocus,
            onChanged: onSearchChanged,
            decoration: appInputDecoration(
              hint: AppStrings.customerSearchHint,
              suffixIcon: const Icon(Icons.search, color: AppColors.muted),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: CustomerSearchResults(
              state: state,
              scrollController: scrollController,
              onRetry: onRetry,
              onCustomerTap: onCustomerTap,
              onRecordPayment: onRecordPayment,
            ),
          ),
        ],
      ),
    );
  }
}

class CustomerSearchResults extends StatelessWidget {
  const CustomerSearchResults({
    required this.state,
    required this.scrollController,
    required this.onRetry,
    required this.onCustomerTap,
    required this.onRecordPayment,
    super.key,
  });

  final CustomerSearchState state;
  final ScrollController scrollController;
  final VoidCallback onRetry;
  final ValueChanged<CustomerModel> onCustomerTap;
  final ValueChanged<CustomerModel> onRecordPayment;

  @override
  Widget build(BuildContext context) {
    if (!state.hasQuery) {
      return const CustomerSearchMessage(AppStrings.customerSearchEmpty);
    }
    if (state.isLoading && !state.hasLoaded) {
      return const Center(child: CircularProgressIndicator());
    }
    if (!state.hasLoaded && state.errorMessage != null) {
      return CustomersLoadError(
        message: state.errorMessage!,
        onRetry: onRetry,
      );
    }

    final now = DateTime.now();
    return ListView(
      controller: scrollController,
      children: [
        for (final customer in state.customers) ...[
          CustomerCard(
            customer: customer,
            now: now,
            onTap: () => onCustomerTap(customer),
            onRecordPayment: () => onRecordPayment(customer),
          ),
          const SizedBox(height: 12),
        ],
        if (state.hasLoaded && state.customers.isEmpty)
          const CustomerSearchMessage(AppStrings.noCustomersFound),
        if (state.isLoadingMore) const AppPaginationLoading(),
      ],
    );
  }
}

class CustomerSearchMessage extends StatelessWidget {
  const CustomerSearchMessage(this.message, {super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Center(
        child: Text(
          message,
          style: UI.typography.bodyMedium.copyWith(color: AppColors.muted),
        ),
      ),
    );
  }
}
