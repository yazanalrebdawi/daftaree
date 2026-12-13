import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/features/home/domain/entities/movement.dart';
import 'package:daftare/features/home/presentation/widgets/movement_card.dart';

class RecentMovementsSection extends StatelessWidget {
  const RecentMovementsSection({required this.movements, super.key});

  final List<Movement> movements;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(AppStrings.homeRecentMovements,
                style: UI.typography.titleMedium),
            // The full movement list is not built yet.
            GestureDetector(
              onTap: () {},
              child: Text(
                AppStrings.homeShowAll,
                style:
                    UI.typography.labelMedium.copyWith(color: AppColors.muted),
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
