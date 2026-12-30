import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/widgets/toast_notification.dart';
import 'package:daftare/features/customers/customers_enums.dart';
import 'package:daftare/features/customers/data/models/customer_model.dart';
import 'package:daftare/features/customers/helpers/customer_view.dart';
import 'package:daftare/features/customers/presentation/bloc/customer_details/customer_details_bloc.dart';
import 'package:daftare/features/customers/presentation/bloc/customer_details/customer_details_event.dart';
import 'package:daftare/features/customers/presentation/bloc/customer_details/customer_details_state.dart';
import 'package:daftare/features/customers/presentation/widgets/forms/new_customer_form.dart';

class EditCustomerSheet extends StatelessWidget {
  const EditCustomerSheet({required this.customer, super.key});

  final CustomerModel customer;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CustomerDetailsBloc, CustomerDetailsState>(
      listenWhen: (previous, current) {
        final updated = current.success == CustomerDetailsSuccess.updated &&
            previous.success != current.success;
        final failed = current.errorMessage != null &&
            current.errorMessage != previous.errorMessage;
        return updated || failed;
      },
      listener: (context, state) {
        if (state.success == CustomerDetailsSuccess.updated) {
          Navigator.of(context).pop();
          return;
        }
        final message = state.errorMessage;
        if (message == null || message.isEmpty) return;
        ToastificationUtil.error(message);
      },
      builder: (context, state) {
        return NewCustomerForm(
          initialName: customer.name,
          initialPhone: customerPhone(customer),
          submitLabel: AppStrings.saveChanges,
          isSubmitting: state.isUpdating,
          showNote: false,
          onSubmit: (name, phone) => context.read<CustomerDetailsBloc>().add(
                CustomerUpdateRequested(name: name, phone: phone),
              ),
        );
      },
    );
  }
}
