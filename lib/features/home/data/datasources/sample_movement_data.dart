import 'package:daftare/features/home/domain/entities/movement.dart';

const String sampleShopName = 'دكان أبو أحمد';

/// Exchange rate in Syrian pounds for one US dollar.
const int sampleExchangeRateSyp = 14500;

/// Placeholder movements for today, newest first, until the API data source
/// is added. Totals: income $195.00, expenses $75.00.
List<Movement> sampleMovements(DateTime now) {
  DateTime at(int hour, int minute) =>
      DateTime(now.year, now.month, now.day, hour, minute);

  return [
    Movement(
      id: '4',
      title: 'شراء مواد تنظيف',
      counterparty: 'مصاريف تشغيل',
      type: MovementType.expense,
      paymentMethod: PaymentMethod.cash,
      amountCents: 5000,
      occurredAt: at(15, 0),
    ),
    Movement(
      id: '3',
      title: 'بيع قماش',
      counterparty: 'محل البركة',
      type: MovementType.income,
      paymentMethod: PaymentMethod.credit,
      amountCents: 11000,
      occurredAt: at(13, 40),
    ),
    Movement(
      id: '2',
      title: 'دفع فاتورة كهرباء المحل',
      counterparty: 'مصاريف تشغيل',
      type: MovementType.expense,
      paymentMethod: PaymentMethod.cash,
      amountCents: 2500,
      occurredAt: at(11, 15),
    ),
    Movement(
      id: '1',
      title: 'بيع بضاعة قطع غيار',
      counterparty: 'أحمد المحمود',
      type: MovementType.income,
      paymentMethod: PaymentMethod.cash,
      amountCents: 8500,
      occurredAt: at(10, 30),
    ),
  ];
}
