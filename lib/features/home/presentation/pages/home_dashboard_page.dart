import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/widgets/app_bottom_sheet.dart';
import 'package:daftare/core/widgets/ui_button.dart';
import 'package:daftare/features/customers/data/datasources/sample_customer_data.dart';
import 'package:daftare/features/customers/presentation/widgets/receive_payment_form.dart';
import 'package:daftare/features/home/domain/entities/daily_summary.dart';
import 'package:daftare/features/home/domain/entities/movement.dart';
import 'package:daftare/features/home/presentation/widgets/daily_profit_card.dart';
import 'package:daftare/features/home/presentation/widgets/empty_movements_card.dart';
import 'package:daftare/features/home/presentation/widgets/exchange_rate_banner.dart';
import 'package:daftare/features/home/presentation/widgets/home_header.dart';
import 'package:daftare/features/home/presentation/widgets/recent_movements_section.dart';

/// Number of movements listed on the home screen before "عرض الكل".
const int homeRecentMovementsCount = 2;

/// The home tab: today's totals and the latest movements.
class HomeDashboardPage extends StatelessWidget {
  const HomeDashboardPage({
    required this.shopName,
    required this.sypPerUsd,
    required this.movements,
    super.key,
  });

  final String shopName;
  final int sypPerUsd;

  /// Today's movements, newest first.
  final List<Movement> movements;

  @override
  Widget build(BuildContext context) {
    final summary = DailySummary.fromMovements(movements);

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.all(AppSizes.pageGutter),
        children: [
          HomeHeader(shopName: shopName, sypPerUsd: sypPerUsd),
          const SizedBox(height: 16),
          ExchangeRateBanner(sypPerUsd: sypPerUsd),
          const SizedBox(height: 16),
          DailyProfitCard(summary: summary),
          const SizedBox(height: 24),
          if (movements.isEmpty)
            const EmptyMovementsCard()
          else
            RecentMovementsSection(
              movements: movements.take(homeRecentMovementsCount).toList(),
            ),
          const SizedBox(height: 24),
          Center(
            child: UIButton.primary(
              label: AppStrings.newMovement,
              onPressed: () => AppBottomSheet.show(
                context,
                title: AppStrings.recordPayment,
                subtitle: sampleCustomers(DateTime.now()).first.name,
                // UI only: the payment is not saved until the movement flow exists.
                child: ReceivePaymentForm(
                  customer: sampleCustomers(DateTime.now()).first,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
