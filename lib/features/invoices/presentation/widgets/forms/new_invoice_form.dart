import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/currency/display_currency.dart';
import 'package:daftare/core/di/service_locator.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/core/widgets/app_dropdown.dart';
import 'package:daftare/core/widgets/app_text_field.dart';
import 'package:daftare/core/widgets/loading_button_bloc_builder.dart';
import 'package:daftare/core/widgets/toast_notification.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_list/customers_list_bloc.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_list/customers_list_state.dart';
import 'package:daftare/features/home/helpers/customer_lookup.dart';
import 'package:daftare/features/home/helpers/movement_choices.dart';
import 'package:daftare/features/invoices/helpers/invoice_formatters.dart';
import 'package:daftare/features/invoices/helpers/invoice_view.dart';
import 'package:daftare/features/invoices/invoices_enums.dart';
import 'package:daftare/features/invoices/params/create_invoice_params.dart';
import 'package:daftare/features/invoices/params/invoice_item_params.dart';
import 'package:daftare/features/invoices/presentation/bloc/invoices_bloc.dart';
import 'package:daftare/features/invoices/presentation/bloc/invoices_event.dart';
import 'package:daftare/features/invoices/presentation/bloc/invoices_state.dart';

const _noCustomer = '';

/// Body of the add-invoice sheet. Saving posts the invoice to the API.
class NewInvoiceForm extends StatefulWidget {
  const NewInvoiceForm({super.key});

  @override
  State<NewInvoiceForm> createState() => _NewInvoiceFormState();
}

class _NewInvoiceFormState extends State<NewInvoiceForm> {
  final _descriptionController = TextEditingController();
  final _quantityController = TextEditingController(text: '1');
  final _priceController = TextEditingController();
  final _descriptionFocus = FocusNode();
  final _quantityFocus = FocusNode();
  final _priceFocus = FocusNode();

  var _customerName = _noCustomer;
  var _paymentMethod = invoicePaymentCash;
  late var _currency = _defaultCurrency();
  String? _customerError;
  String? _descriptionError;
  String? _quantityError;
  String? _priceError;

  @override
  void initState() {
    super.initState();
    _descriptionController.addListener(_clearDescriptionError);
    _quantityController.addListener(_clearQuantityError);
    _priceController.addListener(_clearPriceError);
  }

  // AppManagerBloc has no user after an app restart, so the default comes
  // from DisplayCurrencyController, which HomePage fills from GET /auth/me.
  String _defaultCurrency() =>
      movementCurrencyCode(di<DisplayCurrencyController>().defaultCurrency);

  void _clearDescriptionError() {
    if (_descriptionError == null) return;
    setState(() => _descriptionError = null);
  }

  void _clearQuantityError() {
    if (_quantityError == null) return;
    setState(() => _quantityError = null);
  }

  void _clearPriceError() {
    if (_priceError == null) return;
    setState(() => _priceError = null);
  }

  void _submit(List<String> customerNames) {
    final description = _descriptionController.text.trim();
    final quantity = _quantityController.text;
    final unitPrice = _priceController.text;
    final customers = context.read<CustomersListBloc>().state.customers;
    final customerId = customerIdByName(customers, _customerName);
    final credit = _paymentMethod == invoicePaymentCredit;

    final customerError = credit && customerId == null
        ? AppStrings.invoiceCreditCustomerRequired
        : null;
    final descriptionError =
        description.isEmpty ? AppStrings.invoiceDescriptionRequired : null;
    final quantityError = invoiceQuantityValid(quantity)
        ? null
        : AppStrings.invoiceQuantityInvalid;
    final priceError =
        invoicePriceValid(unitPrice) ? null : AppStrings.invoicePriceInvalid;

    if (customerError != null ||
        descriptionError != null ||
        quantityError != null ||
        priceError != null) {
      setState(() {
        _customerError = customerError;
        _descriptionError = descriptionError;
        _quantityError = quantityError;
        _priceError = priceError;
      });
      return;
    }

    context.read<InvoicesBloc>().add(
          InvoiceCreateRequested(
            CreateInvoiceParams(
              paymentMethod: _paymentMethod,
              currency: _currency,
              customerId: customerId,
              items: [
                InvoiceItemParams(
                  description: description,
                  quantity: normalizeInvoiceNumber(quantity),
                  unitPrice: normalizeInvoiceNumber(unitPrice),
                ),
              ],
            ),
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final available = MediaQuery.sizeOf(context).height -
        MediaQuery.viewInsetsOf(context).bottom -
        180;

    return BlocConsumer<InvoicesBloc, InvoicesState>(
      listenWhen: (previous, current) {
        final created = current.success == InvoicesSuccess.created &&
            previous.success != current.success;
        final failed = current.errorMessage != null &&
            current.errorMessage != previous.errorMessage &&
            previous.isCreating;
        return created || failed;
      },
      listener: (context, state) {
        if (state.success == InvoicesSuccess.created) {
          Navigator.of(context).pop();
          return;
        }
        final message = state.errorMessage;
        if (message == null || message.isEmpty) return;
        ToastificationUtil.error(message);
      },
      builder: (context, invoiceState) {
        return BlocBuilder<CustomersListBloc, CustomersListState>(
          buildWhen: (previous, current) =>
              previous.customers != current.customers,
          builder: (context, customersState) {
            final names = [
              _noCustomer,
              ...customerNames(customersState.customers),
            ];
            return ConstrainedBox(
              constraints: BoxConstraints(maxHeight: available),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AppDropdown<String>(
                      label: AppStrings.invoiceCustomerLabel,
                      items: names,
                      value: names.contains(_customerName)
                          ? _customerName
                          : _noCustomer,
                      itemLabel: (name) => name.isEmpty
                          ? AppStrings.invoiceCustomerOptional
                          : name,
                      onChanged: (name) {
                        if (name == null) return;
                        setState(() {
                          _customerName = name;
                          _customerError = null;
                        });
                      },
                    ),
                    if (_customerError != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        _customerError!,
                        style: UI.typography.bodySmall.copyWith(
                          color: AppColors.accent,
                        ),
                      ),
                    ],
                    const SizedBox(height: 16),
                    AppTextField(
                      label: AppStrings.invoiceDescriptionLabel,
                      controller: _descriptionController,
                      focusNode: _descriptionFocus,
                      textInputAction: TextInputAction.next,
                      onSubmitted: (_) => _quantityFocus.requestFocus(),
                      errorText: _descriptionError,
                    ),
                    const SizedBox(height: 16),
                    AppTextField(
                      label: AppStrings.invoiceQuantityLabel,
                      hint: AppStrings.invoiceQuantityHint,
                      controller: _quantityController,
                      focusNode: _quantityFocus,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      textInputAction: TextInputAction.next,
                      onSubmitted: (_) => _priceFocus.requestFocus(),
                      errorText: _quantityError,
                    ),
                    const SizedBox(height: 16),
                    AppTextField(
                      label: AppStrings.invoiceUnitPriceLabel,
                      hint: AppStrings.invoicePriceHint,
                      controller: _priceController,
                      focusNode: _priceFocus,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      textInputAction: TextInputAction.done,
                      onSubmitted: (_) => _submit(names),
                      errorText: _priceError,
                    ),
                    // Dual currency off: the invoice uses default_currency only.
                    if (context.money.dualEnabled) ...[
                    const SizedBox(height: 16),
                    Text(
                      AppStrings.invoiceCurrencyLabel,
                      style: UI.typography.labelLarge,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: _PayOption(
                            label: AppStrings.currencyUsd,
                            selected: _currency == 'USD',
                            onTap: () => setState(() => _currency = 'USD'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _PayOption(
                            label: AppStrings.currencySyp,
                            selected: _currency == 'SYP',
                            onTap: () => setState(() => _currency = 'SYP'),
                          ),
                        ),
                      ],
                    ),
                    ],
                    const SizedBox(height: 16),
                    Text(
                      AppStrings.movementPaymentMethodLabel,
                      style: UI.typography.labelLarge,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: _PayOption(
                            label: AppStrings.movementPayCash,
                            selected: _paymentMethod == invoicePaymentCash,
                            onTap: () => setState(
                              () => _paymentMethod = invoicePaymentCash,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _PayOption(
                            label: AppStrings.movementPayCredit,
                            selected: _paymentMethod == invoicePaymentCredit,
                            onTap: () => setState(
                              () => _paymentMethod = invoicePaymentCredit,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    LoadingButtonBlocBuilder<InvoicesBloc, InvoicesState>(
                      isLoadingFromState: (state) => state.isCreating,
                      label: AppStrings.invoiceIssue,
                      onPressed: invoiceState.isCreating
                          ? null
                          : () => _submit(names),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  void dispose() {
    _descriptionController.removeListener(_clearDescriptionError);
    _quantityController.removeListener(_clearQuantityError);
    _priceController.removeListener(_clearPriceError);
    _descriptionController.dispose();
    _quantityController.dispose();
    _priceController.dispose();
    _descriptionFocus.dispose();
    _quantityFocus.dispose();
    _priceFocus.dispose();
    super.dispose();
  }
}

class _PayOption extends StatelessWidget {
  const _PayOption({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: AppSizes.controlHeight,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? AppColors.primaryTint : AppColors.surface,
          borderRadius: BorderRadius.circular(AppSizes.radius),
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.line,
          ),
        ),
        child: Text(
          label,
          style: UI.typography.body(const TextStyle(fontSize: 16)).copyWith(
                color: selected ? AppColors.primary : AppColors.ink,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
              ),
        ),
      ),
    );
  }
}
