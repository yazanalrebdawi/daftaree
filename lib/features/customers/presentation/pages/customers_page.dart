import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/pagination/app_pagination_loading.dart';
import 'package:daftare/core/di/service_locator.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/core/widgets/app_bottom_sheet.dart';
import 'package:daftare/core/widgets/app_page_header.dart';
import 'package:daftare/core/widgets/toast_notification.dart';
import 'package:daftare/core/widgets/ui_button.dart';
import 'package:daftare/features/customers/data/models/customer_model.dart';
import 'package:daftare/features/customers/presentation/bloc/customer_details/customer_details_bloc.dart';
import 'package:daftare/features/customers/presentation/bloc/customer_details/customer_details_event.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_list/customers_list_bloc.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_list/customers_list_event.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_list/customers_list_state.dart';
import 'package:daftare/features/customers/presentation/pages/customer_account_page.dart';
import 'package:daftare/features/customers/presentation/pages/customer_search_page.dart';
import 'package:daftare/features/customers/presentation/widgets/forms/new_customer_sheet.dart';
import 'package:daftare/features/customers/presentation/widgets/forms/receive_payment_form.dart';
import 'package:daftare/features/customers/presentation/widgets/list/customer_card.dart';
import 'package:daftare/features/customers/presentation/widgets/list/customers_empty_state.dart';
import 'package:daftare/features/customers/presentation/widgets/list/customers_filter_chips.dart';
import 'package:daftare/features/customers/presentation/widgets/list/customers_search_field.dart';
import 'package:daftare/features/customers/presentation/widgets/list/customers_total_card.dart';
import 'package:daftare/features/customers/presentation/widgets/shared/customers_load_error.dart';
import 'package:decimal/decimal.dart';

class CustomersPage extends StatefulWidget {
  const CustomersPage({super.key});

  @override
  State<CustomersPage> createState() => _CustomersPageState();
}

class _CustomersPageState extends State<CustomersPage> {
  final _scrollController = ScrollController();
  String? _shownError;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    final fillsViewport = position.maxScrollExtent > 0;
    if (fillsViewport && position.pixels < position.maxScrollExtent * 0.9) {
      return;
    }
    context.read<CustomersListBloc>().add(const CustomersLoadMoreRequested());
  }

  void _loadMoreIfNeeded() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _onScroll();
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CustomersListBloc, CustomersListState>(
      listenWhen: (previous, current) {
        final failed = current.errorMessage != null &&
            current.errorMessage != previous.errorMessage &&
            current.hasLoaded &&
            !previous.isCreating;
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
        return CustomersListContent(
          state: state,
          scrollController: _scrollController,
          onSearchTap: () => _openSearch(context),
          onFilterChanged: (filter) => context.read<CustomersListBloc>().add(
                CustomersOwingFilterChanged(filter == CustomerListFilter.owing),
              ),
          onRetry: () => context
              .read<CustomersListBloc>()
              .add(const CustomersRetryRequested()),
          onAdd: () => _openNewCustomer(context),
          onCustomerTap: (customer) => _openAccount(context, customer),
          onRecordPayment: (customer) => _openPayment(context, customer),
        );
      },
    );
  }

  Future<void> _openSearch(BuildContext context) async {
    await openCustomerSearch(context);
    if (!context.mounted) return;
    context.read<CustomersListBloc>().add(const CustomersRefreshed());
  }

  Future<void> _openAccount(
    BuildContext context,
    CustomerModel customer,
  ) async {
    await openCustomerAccount(context, customer.id);
    if (!context.mounted) return;
    context.read<CustomersListBloc>().add(const CustomersRefreshed());
  }

  void _openNewCustomer(BuildContext context) {
    final listBloc = context.read<CustomersListBloc>();
    AppBottomSheet.show(
      context,
      title: AppStrings.newCustomerTitle,
      subtitle: AppStrings.newCustomerSubtitle,
      child: BlocProvider.value(
        value: listBloc,
        child: const NewCustomerSheet(),
      ),
    );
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
    context.read<CustomersListBloc>().add(const CustomersRefreshed());
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }
}

class CustomersListContent extends StatelessWidget {
  const CustomersListContent({
    required this.state,
    required this.scrollController,
    required this.onSearchTap,
    required this.onFilterChanged,
    required this.onRetry,
    required this.onAdd,
    required this.onCustomerTap,
    required this.onRecordPayment,
    super.key,
  });

  final CustomersListState state;
  final ScrollController scrollController;
  final VoidCallback onSearchTap;
  final ValueChanged<CustomerListFilter> onFilterChanged;
  final VoidCallback onRetry;
  final VoidCallback onAdd;
  final ValueChanged<CustomerModel> onCustomerTap;
  final ValueChanged<CustomerModel> onRecordPayment;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final summary = state.summary;
    final totalOwedCents = usdCentsFromDecimal(
      summary?.totalReceivablesUsd ?? Decimal.zero,
    );
    final shopHasCustomers = (summary?.customersCount ?? 0) > 0;
    final filter = state.owingOnly
        ? CustomerListFilter.owing
        : CustomerListFilter.all;
    final noCustomers =
        state.hasLoaded && !shopHasCustomers && !state.owingOnly;

    return SafeArea(
      bottom: false,
      child: ListView(
        controller: scrollController,
        padding: const EdgeInsets.all(AppSizes.pageGutter),
        children: [
          AppPageHeader(title: AppStrings.customersTitle),
          const SizedBox(height: 24),
          CustomersTotalCard(totalOwedCents: totalOwedCents),
          if (state.isLoading && !state.hasLoaded)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 48),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (!state.hasLoaded && state.errorMessage != null)
            CustomersLoadError(
              message: state.errorMessage!,
              onRetry: onRetry,
            )
          else ...[
            if (shopHasCustomers) ...[
              const SizedBox(height: 16),
              CustomersSearchField(onTap: onSearchTap),
            ],
            const SizedBox(height: 16),
            CustomersFilterChips(
              filter: filter,
              allCount: summary?.customersCount ?? 0,
              owingCount: summary?.owingCount ?? 0,
              onChanged: onFilterChanged,
            ),
            const SizedBox(height: 12),
            if (noCustomers)
              CustomersEmptyState(onAdd: onAdd)
            else ...[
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
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: Center(
                    child: Text(
                      state.owingOnly
                          ? AppStrings.customersNoneOwing
                          : AppStrings.noCustomersFound,
                      style: UI.typography.bodyMedium.copyWith(
                        color: AppColors.muted,
                      ),
                    ),
                  ),
                ),
              if (state.isLoadingMore) const AppPaginationLoading(),
              const SizedBox(height: 4),
              UIButton.primary(
                label: AppStrings.addCustomer,
                expanded: true,
                backgroundColor: AppColors.primaryTint,
                foregroundColor: AppColors.primary,
                onPressed: onAdd,
              ),
            ],
          ],
        ],
      ),
    );
  }
}
