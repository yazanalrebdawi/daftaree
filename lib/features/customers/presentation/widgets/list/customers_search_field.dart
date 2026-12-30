import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/core/widgets/app_input.dart';

/// Looks like the search field, but opens the dedicated search page.
class CustomersSearchField extends StatelessWidget {
  const CustomersSearchField({required this.onTap, super.key});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AbsorbPointer(
        child: TextField(
          readOnly: true,
          decoration: appInputDecoration(
            hint: AppStrings.customerSearchHint,
            suffixIcon: const Icon(Icons.search, color: AppColors.muted),
          ),
        ),
      ),
    );
  }
}
