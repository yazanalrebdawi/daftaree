import 'package:flutter/material.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/features/customers/data/models/customer_model.dart';
import 'package:daftare/features/customers/helpers/customer_view.dart';

class CustomerAccountHeader extends StatelessWidget {
  const CustomerAccountHeader({
    required this.customer,
    required this.onBack,
    required this.onDelete,
    super.key,
  });

  final CustomerModel customer;
  final VoidCallback onBack;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final phone = customerPhone(customer);

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(customer.name, style: UI.typography.titleLarge),
              if (phone.isNotEmpty) ...[
                const SizedBox(height: 2),
                Text(
                  phone,
                  textDirection: TextDirection.ltr,
                  style: UI.typography.bodyMedium.copyWith(
                    color: AppColors.muted,
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(width: 8),
        _HeaderIconButton(icon: Icons.delete_outline, onTap: onDelete),
        const SizedBox(width: 8),
        const _HeaderIconButton(icon: Icons.more_vert),
        const SizedBox(width: 8),
        _HeaderIconButton(icon: Icons.arrow_back, onTap: onBack),
      ],
    );
  }
}

class _HeaderIconButton extends StatelessWidget {
  const _HeaderIconButton({required this.icon, this.onTap});

  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          color: AppColors.surface,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: AppColors.ink, size: UI.sizes.iconSm),
      ),
    );
  }
}
