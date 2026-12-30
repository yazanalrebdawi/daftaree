import 'package:equatable/equatable.dart';
import 'package:daftare/features/invoices/data/models/invoice_model.dart';
import 'package:daftare/features/invoices/data/models/invoices_summary_model.dart';
import 'package:daftare/features/invoices/data/models/shop_model.dart';
import 'package:daftare/features/invoices/invoices_enums.dart';
import 'package:daftare/features/invoices/presentation/widgets/list/invoice_filter_chips.dart';

class InvoicesState extends Equatable {
  const InvoicesState({
    this.invoices = const [],
    this.summary,
    this.filter = InvoiceListFilter.all,
    this.currentPage = 1,
    this.lastPage = 1,
    this.total = 0,
    this.hasLoaded = false,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.isRefreshing = false,
    this.isCreating = false,
    this.isCancelling = false,
    this.isIssuingFromSale = false,
    this.selectedId,
    this.selectedInvoice,
    this.shop,
    this.isLoadingDetails = false,
    this.detailsError,
    this.success,
    this.createdInvoiceId,
    this.errorMessage,
  });

  final List<InvoiceModel> invoices;
  final InvoicesSummaryModel? summary;
  final InvoiceListFilter filter;
  final int currentPage;
  final int lastPage;
  final int total;
  final bool hasLoaded;
  final bool isLoading;
  final bool isLoadingMore;
  final bool isRefreshing;
  final bool isCreating;
  final bool isCancelling;
  final bool isIssuingFromSale;
  final int? selectedId;
  final InvoiceModel? selectedInvoice;
  final ShopModel? shop;
  final bool isLoadingDetails;
  final String? detailsError;
  final InvoicesSuccess? success;
  final int? createdInvoiceId;
  final String? errorMessage;

  bool get hasMore =>
      currentPage < lastPage || (total > 0 && invoices.length < total);

  bool get isSubmitting => isCreating || isIssuingFromSale;

  InvoicesState copyWith({
    List<InvoiceModel>? invoices,
    InvoicesSummaryModel? summary,
    InvoiceListFilter? filter,
    int? currentPage,
    int? lastPage,
    int? total,
    bool? hasLoaded,
    bool? isLoading,
    bool? isLoadingMore,
    bool? isRefreshing,
    bool? isCreating,
    bool? isCancelling,
    bool? isIssuingFromSale,
    int? selectedId,
    InvoiceModel? selectedInvoice,
    ShopModel? shop,
    bool? isLoadingDetails,
    String? detailsError,
    bool clearDetailsError = false,
    InvoicesSuccess? success,
    bool clearSuccess = false,
    int? createdInvoiceId,
    bool clearCreatedInvoiceId = false,
    String? errorMessage,
    bool clearError = false,
  }) {
    return InvoicesState(
      invoices: invoices ?? this.invoices,
      summary: summary ?? this.summary,
      filter: filter ?? this.filter,
      currentPage: currentPage ?? this.currentPage,
      lastPage: lastPage ?? this.lastPage,
      total: total ?? this.total,
      hasLoaded: hasLoaded ?? this.hasLoaded,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      isCreating: isCreating ?? this.isCreating,
      isCancelling: isCancelling ?? this.isCancelling,
      isIssuingFromSale: isIssuingFromSale ?? this.isIssuingFromSale,
      selectedId: selectedId ?? this.selectedId,
      selectedInvoice: selectedInvoice ?? this.selectedInvoice,
      shop: shop ?? this.shop,
      isLoadingDetails: isLoadingDetails ?? this.isLoadingDetails,
      detailsError:
          clearDetailsError ? null : (detailsError ?? this.detailsError),
      success: clearSuccess ? null : (success ?? this.success),
      createdInvoiceId: clearCreatedInvoiceId
          ? null
          : (createdInvoiceId ?? this.createdInvoiceId),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
        invoices,
        summary,
        filter,
        currentPage,
        lastPage,
        total,
        hasLoaded,
        isLoading,
        isLoadingMore,
        isRefreshing,
        isCreating,
        isCancelling,
        isIssuingFromSale,
        selectedId,
        selectedInvoice,
        shop,
        isLoadingDetails,
        detailsError,
        success,
        createdInvoiceId,
        errorMessage,
      ];
}
