import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/widgets/app_text_field.dart';
import 'package:daftare/core/widgets/loading_button_bloc_builder.dart';
import 'package:daftare/core/widgets/toast_notification.dart';
import 'package:daftare/features/invoices/helpers/invoice_formatters.dart';
import 'package:daftare/features/invoices/invoices_enums.dart';
import 'package:daftare/features/invoices/params/invoice_item_params.dart';
import 'package:daftare/features/invoices/params/issue_invoice_from_sale_params.dart';
import 'package:daftare/features/invoices/presentation/bloc/invoices_bloc.dart';
import 'package:daftare/features/invoices/presentation/bloc/invoices_event.dart';
import 'package:daftare/features/invoices/presentation/bloc/invoices_state.dart';
import 'package:daftare/features/transactions/data/models/transaction_model.dart';

/// Issues an invoice for a sale that is already saved. Only the items are sent.
class IssueInvoiceFromSaleForm extends StatefulWidget {
  const IssueInvoiceFromSaleForm({required this.movement, super.key});

  final TransactionModel movement;

  @override
  State<IssueInvoiceFromSaleForm> createState() =>
      _IssueInvoiceFromSaleFormState();
}

class _IssueInvoiceFromSaleFormState extends State<IssueInvoiceFromSaleForm> {
  late final _descriptionController = TextEditingController(
    text: widget.movement.description?.trim() ?? '',
  );
  final _quantityController = TextEditingController(text: '1');
  late final _priceController = TextEditingController(
    text: widget.movement.amount.toString(),
  );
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
    final description = _descriptionController.text.trim();
    final quantity = _quantityController.text;
    final unitPrice = _priceController.text;

    final descriptionError =
        description.isEmpty ? AppStrings.invoiceDescriptionRequired : null;
    final quantityError = invoiceQuantityValid(quantity)
        ? null
        : AppStrings.invoiceQuantityInvalid;
    final priceError =
        invoicePriceValid(unitPrice) ? null : AppStrings.invoicePriceInvalid;

    if (descriptionError != null ||
        quantityError != null ||
        priceError != null) {
      setState(() {
        _descriptionError = descriptionError;
        _quantityError = quantityError;
        _priceError = priceError;
      });
      return;
    }

    context.read<InvoicesBloc>().add(
          InvoiceIssueFromSaleRequested(
            transactionId: widget.movement.id,
            params: IssueInvoiceFromSaleParams(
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
    return BlocConsumer<InvoicesBloc, InvoicesState>(
      listenWhen: (previous, current) {
        final issued = current.success == InvoicesSuccess.issuedFromSale &&
            previous.success != current.success;
        final failed = current.errorMessage != null &&
            current.errorMessage != previous.errorMessage &&
            previous.isIssuingFromSale;
        return issued || failed;
      },
      listener: (context, state) {
        if (state.success == InvoicesSuccess.issuedFromSale) {
          Navigator.of(context).pop();
          return;
        }
        final message = state.errorMessage;
        if (message == null || message.isEmpty) return;
        ToastificationUtil.error(message);
      },
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppTextField(
              label: AppStrings.invoiceDescriptionLabel,
              controller: _descriptionController,
              errorText: _descriptionError,
            ),
            const SizedBox(height: 16),
            AppTextField(
              label: AppStrings.invoiceQuantityLabel,
              hint: AppStrings.invoiceQuantityHint,
              controller: _quantityController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              errorText: _quantityError,
            ),
            const SizedBox(height: 16),
            AppTextField(
              label: AppStrings.invoiceUnitPriceLabel,
              hint: AppStrings.invoicePriceHint,
              controller: _priceController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              errorText: _priceError,
            ),
            const SizedBox(height: 16),
            LoadingButtonBlocBuilder<InvoicesBloc, InvoicesState>(
              isLoadingFromState: (current) => current.isIssuingFromSale,
              label: AppStrings.invoiceIssue,
              onPressed: state.isIssuingFromSale ? null : _submit,
            ),
          ],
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
    super.dispose();
  }
}
