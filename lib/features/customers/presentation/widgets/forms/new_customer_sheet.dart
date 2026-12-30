import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/widgets/toast_notification.dart';
import 'package:daftare/features/customers/customers_enums.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_list/customers_list_bloc.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_list/customers_list_event.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_list/customers_list_state.dart';
import 'package:daftare/features/customers/presentation/widgets/forms/new_customer_form.dart';

class NewCustomerSheet extends StatefulWidget {
  const NewCustomerSheet({
    this.initialName = '',
    this.onCreated,
    super.key,
  });

  final String initialName;
  final ValueChanged<String>? onCreated;

  @override
  State<NewCustomerSheet> createState() => _NewCustomerSheetState();
}

class _NewCustomerSheetState extends State<NewCustomerSheet> {
  String? _submittedName;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CustomersListBloc, CustomersListState>(
      listenWhen: (previous, current) {
        final created = current.success == CustomersListSuccess.created &&
            previous.success != current.success;
        final failed = current.errorMessage != null &&
            current.errorMessage != previous.errorMessage;
        return created || failed;
      },
      listener: (context, state) {
        if (state.success == CustomersListSuccess.created) {
          final name = _submittedName;
          if (name != null) widget.onCreated?.call(name);
          Navigator.of(context).pop();
          return;
        }
        final message = state.errorMessage;
        if (message == null || message.isEmpty) return;
        ToastificationUtil.error(message);
      },
      builder: (context, state) {
        return NewCustomerForm(
          initialName: widget.initialName,
          isSubmitting: state.isCreating,
          onSubmit: (name, phone) {
            _submittedName = name;
            context.read<CustomersListBloc>().add(
                  CustomerCreateRequested(name: name, phone: phone),
                );
          },
        );
      },
    );
  }
}
