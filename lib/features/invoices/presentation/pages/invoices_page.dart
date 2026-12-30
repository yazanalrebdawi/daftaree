import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/pagination/app_pagination_loading.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/core/widgets/app_bottom_sheet.dart';
import 'package:daftare/core/widgets/toast_notification.dart';
import 'package:daftare/core/widgets/ui_button.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_list/customers_list_bloc.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_list/customers_list_event.dart';
import 'package:daftare/features/home/presentation/bloc/dashboard/dashboard_bloc.dart';
import 'package:daftare/features/home/presentation/bloc/dashboard/dashboard_event.dart';
import 'package:daftare/features/home/presentation/bloc/movements/movements_bloc.dart';
import 'package:daftare/features/home/presentation/bloc/movements/movements_event.dart';
import 'package:daftare/features/invoices/data/models/invoice_model.dart';
import 'package:daftare/features/invoices/invoices_enums.dart';
import 'package:daftare/features/invoices/presentation/bloc/invoices_bloc.dart';
import 'package:daftare/features/invoices/presentation/bloc/invoices_event.dart';
import 'package:daftare/features/invoices/presentation/bloc/invoices_state.dart';
import 'package:daftare/features/invoices/presentation/pages/invoice_details_page.dart';
import 'package:daftare/features/invoices/presentation/widgets/forms/new_invoice_form.dart';
import 'package:daftare/features/invoices/presentation/widgets/list/invoice_card.dart';
import 'package:daftare/features/invoices/presentation/widgets/list/invoice_filter_chips.dart';
import 'package:daftare/features/invoices/presentation/widgets/list/invoice_share_section.dart';
import 'package:daftare/features/invoices/presentation/widgets/list/invoices_empty_state.dart';
import 'package:daftare/features/invoices/presentation/widgets/shared/invoices_load_error.dart';

class InvoicesPage extends StatefulWidget {
  const InvoicesPage({super.key});

  @override
  State<InvoicesPage> createState() => _InvoicesPageState();
}

class _InvoicesPageState extends State<InvoicesPage> {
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
    context.read<InvoicesBloc>().add(const InvoicesLoadMoreRequested());
  }

  void _loadMoreIfNeeded() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _onScroll();
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<InvoicesBloc, InvoicesState>(
      listenWhen: (previous, current) {
        final failed = current.errorMessage != null &&
            current.errorMessage != previous.errorMessage &&
            current.hasLoaded &&
            !previous.isCreating;
        final created = current.success == InvoicesSuccess.created &&
            previous.success != current.success;
        final cancelled = current.success == InvoicesSuccess.cancelled &&
            previous.success != current.success;
        final pageChanged = current.invoices != previous.invoices ||
            current.hasMore != previous.hasMore ||
            current.isLoadingMore != previous.isLoadingMore;
        return failed || created || cancelled || pageChanged;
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
        if (state.success == InvoicesSuccess.created ||
            state.success == InvoicesSuccess.cancelled) {
          _refreshBooks(context);
        }
        if (state.success == InvoicesSuccess.created &&
            state.createdInvoiceId != null) {
          final invoiceId = state.createdInvoiceId!;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!context.mounted) return;
            openInvoiceDetails(context, invoiceId);
          });
        }
        if (state.hasMore &&
            !state.isLoadingMore &&
            state.errorMessage == null) {
          _loadMoreIfNeeded();
        }
      },
      builder: (context, state) {
        return InvoicesListContent(
          state: state,
          scrollController: _scrollController,
          onFilterChanged: (filter) => context
              .read<InvoicesBloc>()
              .add(InvoicesFilterChanged(filter)),
          onRetry: () => context
              .read<InvoicesBloc>()
              .add(const InvoicesRetryRequested()),
          onAdd: () => _openNewInvoice(context),
          onInvoiceTap: (invoice) => openInvoiceDetails(context, invoice.id),
        );
      },
    );
  }

  void _refreshBooks(BuildContext context) {
    context.read<DashboardBloc>().add(const DashboardRefreshed());
    context.read<MovementsBloc>().add(const MovementsRefreshed());
    context.read<CustomersListBloc>().add(const CustomersRefreshed());
  }

  void _openNewInvoice(BuildContext context) {
    final invoicesBloc = context.read<InvoicesBloc>();
    final customersBloc = context.read<CustomersListBloc>();
    AppBottomSheet.show(
      context,
      title: AppStrings.newInvoiceTitle,
      subtitle: AppStrings.newInvoiceSubtitle,
      child: MultiBlocProvider(
        providers: [
          BlocProvider.value(value: invoicesBloc),
          BlocProvider.value(value: customersBloc),
        ],
        child: const NewInvoiceForm(),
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

class InvoicesListContent extends StatelessWidget {
  const InvoicesListContent({
    required this.state,
    required this.scrollController,
    required this.onFilterChanged,
    required this.onRetry,
    required this.onAdd,
    required this.onInvoiceTap,
    super.key,
  });

  final InvoicesState state;
  final ScrollController scrollController;
  final ValueChanged<InvoiceListFilter> onFilterChanged;
  final VoidCallback onRetry;
  final VoidCallback onAdd;
  final ValueChanged<InvoiceModel> onInvoiceTap;

  @override
  Widget build(BuildContext context) {
    final summary = state.summary;
    final shopHasInvoices = (summary?.invoicesCount ?? 0) > 0;
    final noInvoices =
        state.hasLoaded && !shopHasInvoices && state.filter == InvoiceListFilter.all;

    return SafeArea(
      bottom: false,
      child: ListView(
        controller: scrollController,
        padding: const EdgeInsets.all(AppSizes.pageGutter),
        children: [
          _InvoicesHeader(onAdd: onAdd),
          const SizedBox(height: 24),
          if (state.isLoading && !state.hasLoaded)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 48),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (!state.hasLoaded && state.errorMessage != null)
            InvoicesLoadError(
              message: state.errorMessage!,
              onRetry: onRetry,
            )
          else if (noInvoices)
            InvoicesEmptyState(onAdd: onAdd)
          else ...[
            InvoiceFilterChips(
              filter: state.filter,
              summary: summary,
              onChanged: onFilterChanged,
            ),
            const SizedBox(height: 12),
            if (state.hasLoaded && state.invoices.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Text(
                  AppStrings.invoicesFilterEmpty,
                  textAlign: TextAlign.center,
                  style: UI.typography.bodyMedium.copyWith(
                    color: AppColors.muted,
                  ),
                ),
              )
            else
              for (final invoice in state.invoices) ...[
                GestureDetector(
                  onTap: () => onInvoiceTap(invoice),
                  child: InvoiceCard(invoice: invoice),
                ),
                const SizedBox(height: 24),
                InvoiceShareSection(invoice: invoice),
              ],
            if (state.isLoadingMore) const AppPaginationLoading(),
          ],
        ],
      ),
    );
  }
}

class _InvoicesHeader extends StatelessWidget {
  const _InvoicesHeader({required this.onAdd});

  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppStrings.invoicesTitle,
                style: UI.typography.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                AppStrings.invoicesSubtitle,
                style: UI.typography.bodySmall.copyWith(color: AppColors.muted),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        UIButton.primary(
          label: AppStrings.newInvoice,
          height: 40,
          onPressed: onAdd,
        ),
      ],
    );
  }
}
