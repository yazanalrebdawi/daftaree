import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/currency/display_currency.dart';
import 'package:daftare/core/di/service_locator.dart';
import 'package:daftare/core/widgets/app_bottom_sheet.dart';
import 'package:daftare/core/widgets/loading_button_bloc_builder.dart';
import 'package:daftare/core/widgets/toast_notification.dart';
import 'package:daftare/core/widgets/ui_button.dart';
import 'package:daftare/features/customers/customers_enums.dart';
import 'package:daftare/features/customers/data/models/customer_model.dart';
import 'package:daftare/features/customers/presentation/bloc/customer_search/customer_search_bloc.dart';
import 'package:daftare/features/customers/presentation/bloc/customer_search/customer_search_event.dart';
import 'package:daftare/features/customers/presentation/bloc/customer_search/customer_search_state.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_list/customers_list_bloc.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_list/customers_list_event.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_list/customers_list_state.dart';
import 'package:daftare/features/customers/presentation/widgets/forms/new_customer_sheet.dart';
import 'package:daftare/features/home/helpers/customer_lookup.dart';
import 'package:daftare/features/home/helpers/movement_amount.dart';
import 'package:daftare/features/home/helpers/movement_categories.dart';
import 'package:daftare/features/home/helpers/movement_choices.dart';
import 'package:daftare/features/home/helpers/movement_write.dart';
import 'package:daftare/features/home/home_enums.dart';
import 'package:daftare/features/home/presentation/bloc/movements/movements_bloc.dart';
import 'package:daftare/features/home/presentation/bloc/movements/movements_event.dart';
import 'package:daftare/features/home/presentation/bloc/movements/movements_state.dart';
import 'package:daftare/features/home/presentation/widgets/new_movement/movement_note_field.dart';
import 'package:daftare/features/home/presentation/widgets/new_movement/movement_preview.dart';
import 'package:daftare/features/transactions/data/models/parse_result_model.dart';

/// Opens the new-movement sheet on the Blocs already provided above [context].
void showNewMovementSheet(BuildContext context) {
  context.read<CustomersListBloc>().add(const CustomersRequested());
  context.read<MovementsBloc>().add(const MovementCategoriesRequested());
  AppBottomSheet.show(
    context,
    title: AppStrings.newMovementTitle,
    subtitle: AppStrings.newMovementSubtitle,
    child: MultiBlocProvider(
      providers: [
        BlocProvider.value(value: context.read<MovementsBloc>()),
        BlocProvider.value(value: context.read<CustomersListBloc>()),
        BlocProvider(create: (_) => di<CustomerSearchBloc>()),
      ],
      child: const NewMovementSheet(),
    ),
  );
}

/// Note, voice, type, and preview. Saving sends the reviewed movement to the API.
class NewMovementSheet extends StatefulWidget {
  const NewMovementSheet({super.key});

  @override
  State<NewMovementSheet> createState() => _NewMovementSheetState();
}

class _NewMovementSheetState extends State<NewMovementSheet> {
  final _noteController = TextEditingController();
  final _amountController = TextEditingController();
  int? _customerId;
  String _customerName = '';
  String? _unmatchedCustomerName;
  var _type = MovementType.income;
  // The shop's default_currency, not a fixed USD.
  var _currency = di<DisplayCurrencyController>().defaultCurrency;
  var _paymentMethod = PaymentMethod.cash;
  String _categoryKey = defaultCategoryKey(MovementType.income);
  DateTime _date = DateTime.now();
  String? _amountError;
  String? _rawInput;
  // The short description the parser extracted (e.g. "بيع قماش").
  String? _parsedDescription;
  List<String> _missingFields = const [];
  String? _pendingCreatedName;

  @override
  void initState() {
    super.initState();
    _amountController.addListener(_onAmountChanged);
  }

  void _onAmountChanged() {
    setState(() => _amountError = null);
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(_date.year, _date.month, _date.day),
      firstDate: DateTime(today.year - 2),
      lastDate: today,
    );
    if (picked == null) return;
    setState(() {
      _date = DateTime(
        picked.year,
        picked.month,
        picked.day,
        now.hour,
        now.minute,
      );
    });
  }

  void _parse() {
    context
        .read<MovementsBloc>()
        .add(MovementParseRequested(_noteController.text));
  }

  void _applyParse(ParseResultModel parsed, List<CustomerModel> customers) {
    setState(() {
      if (parsed.type != null) {
        _type = movementTypeFromCode(parsed.type!);
      }
      if (parsed.amount != null) {
        _amountController.text = parsed.amount.toString();
      }
      _currency = movementCurrencyFromCode(parsed.currency);
      _paymentMethod = paymentMethodFromCode(parsed.paymentMethod);
      _categoryKey = parsed.category ?? defaultCategoryKey(_type);
      final parsedName = parsed.customerName?.trim() ?? '';
      if (parsed.customerId != null) {
        _customerId = parsed.customerId;
        _customerName = customerNameById(customers, parsed.customerId) ??
            (parsedName.isEmpty ? _customerName : parsedName);
        _unmatchedCustomerName = null;
      } else if (parsedName.isNotEmpty) {
        _customerId = null;
        _customerName = '';
        _unmatchedCustomerName = parsedName;
      }
      if (parsed.occurredAt != null) {
        _date = parsed.occurredAt!;
      }
      _rawInput = _noteController.text.trim();
      _parsedDescription = parsed.description;
      _missingFields = parsed.missingFields;
    });
    final lookup = parsed.customerName?.trim() ?? '';
    if (parsed.customerId == null && lookup.isNotEmpty) {
      context
          .read<CustomerSearchBloc>()
          .add(CustomerSearchQueryChanged(lookup));
    }
    context.read<MovementsBloc>().add(const MovementParseConsumed());
  }

  void _selectCustomer(List<CustomerModel> customers, String name) {
    if (name == AppStrings.movementNoCustomer) {
      setState(() {
        _customerId = null;
        _customerName = '';
      });
      return;
    }
    setState(() {
      _customerName = name;
      _customerId = customerIdByName(customers, name);
      if (_customerId != null) _unmatchedCustomerName = null;
    });
  }

  void _openAddCustomer() {
    final name = _unmatchedCustomerName ?? '';
    _pendingCreatedName = name;
    final listBloc = context.read<CustomersListBloc>();
    AppBottomSheet.show(
      context,
      title: AppStrings.newCustomerTitle,
      subtitle: AppStrings.newCustomerSubtitle,
      child: BlocProvider.value(
        value: listBloc,
        child: NewCustomerSheet(
          initialName: name,
          onCreated: (createdName) {
            _pendingCreatedName = createdName;
          },
        ),
      ),
    );
  }

  bool get _needsCustomer =>
      _type == MovementType.customerPayment ||
      (_type == MovementType.income && _paymentMethod == PaymentMethod.credit);

  bool get _canSave {
    if (apiAmountFromInput(_amountController.text) == null) return false;
    if (_needsCustomer && _customerId == null) return false;
    if (_missingFields.contains('customer_name') && _customerId == null) {
      return false;
    }
    return true;
  }

  void _save() {
    final amount = apiAmountFromInput(_amountController.text);
    if (amount == null) {
      setState(() => _amountError = AppStrings.movementAmountInvalid);
      return;
    }
    if (_needsCustomer && _customerId == null) {
      ToastificationUtil.error(AppStrings.movementCustomerRequired);
      return;
    }

    final note = _noteController.text.trim();
    context.read<MovementsBloc>().add(
          MovementCreateRequested(
            movementWriteParams(
              type: _type,
              amount: amount,
              currency: _currency,
              paymentMethod: _paymentMethod,
              customerId: _customerId,
              category: _type == MovementType.customerPayment
                  ? null
                  : _categoryKey,
              occurredAt: _date,
              // The parsed short description; the full sentence goes in raw_input.
              description: (_parsedDescription?.trim().isNotEmpty ?? false)
                  ? _parsedDescription!.trim()
                  : note,
              rawInput: _rawInput ?? (note.isEmpty ? null : note),
            ),
          ),
        );
  }

  List<CustomerModel> _pickerCustomers(
    List<CustomerModel> listed,
    List<CustomerModel> searched,
  ) {
    return mergeCustomers(listed, searched);
  }

  List<String> _customerItems(List<CustomerModel> customers) {
    final names = customerNames(customers);
    if (_customerName.isNotEmpty && !names.contains(_customerName)) {
      names.insert(0, _customerName);
    }
    if (!_needsCustomer) {
      return [AppStrings.movementNoCustomer, ...names];
    }
    return names;
  }

  String get _dropdownValue {
    if (_customerName.isNotEmpty) return _customerName;
    if (!_needsCustomer) return AppStrings.movementNoCustomer;
    return '';
  }

  @override
  Widget build(BuildContext context) {
    final available = MediaQuery.sizeOf(context).height -
        MediaQuery.viewInsetsOf(context).bottom -
        180;

    return MultiBlocListener(
      listeners: [
        BlocListener<MovementsBloc, MovementsState>(
          listenWhen: (previous, current) {
            final created = current.success == MovementsSuccess.created &&
                previous.success != current.success;
            final parsed = current.parseResult != null &&
                current.parseResult != previous.parseResult;
            final failed = current.errorMessage != null &&
                current.errorMessage != previous.errorMessage;
            return created || parsed || failed;
          },
          listener: (context, state) {
            if (state.success == MovementsSuccess.created) {
              Navigator.of(context).pop();
              return;
            }
            final parsed = state.parseResult;
            if (parsed != null) {
              final customers = _pickerCustomers(
                context.read<CustomersListBloc>().state.customers,
                context.read<CustomerSearchBloc>().state.customers,
              );
              _applyParse(parsed, customers);
              return;
            }
            final message = state.errorMessage;
            if (message == null || message.isEmpty) return;
            ToastificationUtil.error(message);
          },
        ),
        BlocListener<CustomersListBloc, CustomersListState>(
          listenWhen: (previous, current) =>
              current.success == CustomersListSuccess.created &&
              previous.success != current.success,
          listener: (context, state) {
            final name = _pendingCreatedName?.trim() ?? '';
            if (name.isEmpty) return;
            final created = customerIdByName(state.customers, name);
            if (created != null) {
              setState(() {
                _customerId = created;
                _customerName = name;
                _unmatchedCustomerName = null;
                _pendingCreatedName = null;
              });
              return;
            }
            context
                .read<CustomerSearchBloc>()
                .add(CustomerSearchQueryChanged(name));
          },
        ),
        BlocListener<CustomerSearchBloc, CustomerSearchState>(
          listenWhen: (previous, current) =>
              current.hasLoaded && current.customers != previous.customers,
          listener: (context, state) {
            final pending = _pendingCreatedName?.trim() ?? '';
            if (pending.isEmpty) return;
            final created = customerIdByName(state.customers, pending);
            if (created == null) return;
            setState(() {
              _customerId = created;
              _customerName = pending;
              _unmatchedCustomerName = null;
              _pendingCreatedName = null;
            });
          },
        ),
      ],
      child: BlocBuilder<CustomersListBloc, CustomersListState>(
        buildWhen: (previous, current) =>
            previous.customers != current.customers,
        builder: (context, customersState) {
          return BlocBuilder<CustomerSearchBloc, CustomerSearchState>(
            buildWhen: (previous, current) =>
                previous.customers != current.customers,
            builder: (context, searchState) {
              return BlocBuilder<MovementsBloc, MovementsState>(
                buildWhen: (previous, current) =>
                    previous.categories != current.categories ||
                    previous.isParsing != current.isParsing ||
                    previous.isSaving != current.isSaving,
                builder: (context, movementsState) {
                  final customers = _pickerCustomers(
                    customersState.customers,
                    searchState.customers,
                  );
                  final items = _customerItems(customers);
                  final categories = movementCategoriesForType(
                    movementsState.categories,
                    _type,
                  );
                  final unmatched = _unmatchedCustomerName;
                  final showAdd = unmatched != null &&
                      unmatched.isNotEmpty &&
                      _customerId == null;

                  return ConstrainedBox(
                    constraints: BoxConstraints(maxHeight: available),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          MovementNoteField(
                            controller: _noteController,
                            // Spoken sentence → parse right away.
                            onSpeechDone: _parse,
                          ),
                          const SizedBox(height: 12),
                          UIButton.outlined(
                            label: movementsState.isParsing
                                ? AppStrings.commonLoading
                                : AppStrings.movementParse,
                            expanded: true,
                            onPressed:
                                movementsState.isParsing ? null : _parse,
                          ),
                          const SizedBox(height: 16),
                          MovementPreview(
                            type: _type,
                            onTypeChanged: (type) => setState(() {
                              _type = type;
                              _categoryKey = defaultCategoryKey(type);
                              if (type == MovementType.expense) {
                                _customerId = null;
                                _customerName = '';
                              }
                            }),
                            amountController: _amountController,
                            amountError: _amountError,
                            currency: _currency,
                            onCurrencyChanged: (currency) =>
                                setState(() => _currency = currency),
                            paymentMethod: _paymentMethod,
                            onPaymentMethodChanged: (method) =>
                                setState(() => _paymentMethod = method),
                            categories: categories,
                            categoryKey: _categoryKey,
                            onCategoryChanged: (key) =>
                                setState(() => _categoryKey = key),
                            customerName: _dropdownValue,
                            customers: items,
                            onCustomerChanged: (name) =>
                                _selectCustomer(customers, name),
                            customerHint: showAdd
                                ? '${AppStrings.movementPickCustomer}: $unmatched'
                                : null,
                            onAddCustomer: showAdd ? _openAddCustomer : null,
                            date: _date,
                            onPickDate: _pickDate,
                          ),
                          const SizedBox(height: 24),
                          LoadingButtonBlocBuilder<MovementsBloc,
                              MovementsState>(
                            isLoadingFromState: (state) => state.isSaving,
                            label: AppStrings.movementSave,
                            onPressed: _canSave ? _save : null,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _amountController.removeListener(_onAmountChanged);
    _noteController.dispose();
    _amountController.dispose();
    super.dispose();
  }
}
