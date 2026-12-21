import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/core/widgets/app_text_field.dart';
import 'package:daftare/core/widgets/ui_button.dart';
import 'package:daftare/features/invoices/domain/entities/invoice.dart';
import 'package:daftare/features/invoices/helpers/invoice_formatters.dart';

/// Values collected by the add-invoice sheet.
class NewInvoiceInput {
  const NewInvoiceInput({
    required this.customerName,
    required this.itemDescription,
    required this.quantity,
    required this.unitPriceCents,
    required this.paymentMethod,
  });

  final String customerName;
  final String itemDescription;
  final int quantity;
  final int unitPriceCents;
  final InvoicePaymentMethod paymentMethod;
}

/// Body of the add-invoice sheet.
class NewInvoiceForm extends StatefulWidget {
  const NewInvoiceForm({required this.onSubmit, super.key});

  final ValueChanged<NewInvoiceInput> onSubmit;

  @override
  State<NewInvoiceForm> createState() => _NewInvoiceFormState();
}

class _NewInvoiceFormState extends State<NewInvoiceForm> {
  final _customerController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _quantityController = TextEditingController();
  final _priceController = TextEditingController();
  final _descriptionFocus = FocusNode();
  final _quantityFocus = FocusNode();
  final _priceFocus = FocusNode();

  var _paymentMethod = InvoicePaymentMethod.cash;
  String? _customerError;
  String? _descriptionError;
  String? _quantityError;
  String? _priceError;

  @override
  void initState() {
    super.initState();
    _customerController.addListener(_clearCustomerError);
    _descriptionController.addListener(_clearDescriptionError);
    _quantityController.addListener(_clearQuantityError);
    _priceController.addListener(_clearPriceError);
  }

  void _clearCustomerError() {
    if (_customerError == null) return;
    setState(() => _customerError = null);
  }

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

  void _submit() {
    final customer = _customerController.text.trim();
    final description = _descriptionController.text.trim();
    final quantity = int.tryParse(_quantityController.text.trim());
    final unitPriceCents = centsFromUsd(_priceController.text);

    final customerError =
        customer.isEmpty ? AppStrings.invoiceCustomerRequired : null;
    final descriptionError =
        description.isEmpty ? AppStrings.invoiceDescriptionRequired : null;
    final quantityError = quantity == null || quantity <= 0
        ? AppStrings.invoiceQuantityInvalid
        : null;
    final priceError =
        unitPriceCents == null ? AppStrings.invoicePriceInvalid : null;

    if (customerError != null ||
        descriptionError != null ||
        quantityError != null ||
        priceError != null ||
        quantity == null ||
        unitPriceCents == null) {
      setState(() {
        _customerError = customerError;
        _descriptionError = descriptionError;
        _quantityError = quantityError;
        _priceError = priceError;
      });
      return;
    }

    widget.onSubmit(
      NewInvoiceInput(
        customerName: customer,
        itemDescription: description,
        quantity: quantity,
        unitPriceCents: unitPriceCents,
        paymentMethod: _paymentMethod,
      ),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final available = MediaQuery.sizeOf(context).height -
        MediaQuery.viewInsetsOf(context).bottom -
        180;

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: available),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppTextField(
              label: AppStrings.invoiceCustomerLabel,
              controller: _customerController,
              textInputAction: TextInputAction.next,
              onSubmitted: (_) => _descriptionFocus.requestFocus(),
              errorText: _customerError,
            ),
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
              keyboardType: TextInputType.number,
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
              onSubmitted: (_) => _submit(),
              errorText: _priceError,
            ),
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
                    selected: _paymentMethod == InvoicePaymentMethod.cash,
                    onTap: () => setState(
                      () => _paymentMethod = InvoicePaymentMethod.cash,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _PayOption(
                    label: AppStrings.movementPayCredit,
                    selected: _paymentMethod == InvoicePaymentMethod.credit,
                    onTap: () => setState(
                      () => _paymentMethod = InvoicePaymentMethod.credit,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            UIButton.primary(
              label: AppStrings.invoiceIssue,
              expanded: true,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _customerController.removeListener(_clearCustomerError);
    _descriptionController.removeListener(_clearDescriptionError);
    _quantityController.removeListener(_clearQuantityError);
    _priceController.removeListener(_clearPriceError);
    _customerController.dispose();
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
