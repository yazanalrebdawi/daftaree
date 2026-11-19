import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/app_colors.dart';
import 'package:daftare/features/home/domain/entities/movement.dart';
import 'package:daftare/features/home/presentation/widgets/movement_card.dart';

class RecentMovementsSection extends StatelessWidget {
  const RecentMovementsSection({required this.movements, super.key});

  final List<Movement> movements;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(AppStrings.homeRecentMovements, style: textTheme.titleMedium),
            // The full movement list is not built yet.
            GestureDetector(
              onTap: () {},
              child: Text(
                AppStrings.homeShowAll,
                style: textTheme.labelMedium?.copyWith(color: AppColors.muted),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        for (final movement in movements) ...[
          MovementCard(movement: movement),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}
