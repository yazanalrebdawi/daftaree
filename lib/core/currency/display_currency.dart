import 'package:decimal/decimal.dart';
import 'package:flutter/widgets.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/features/home/helpers/movement_choices.dart';

/// Which currency the app shows totals in, and which currency new entries start with.
///
/// The API returns every total in USD (`*_usd`). Showing pounds is display only:
/// `amount_usd × today's rate`. Nothing is sent to the server (api.ar.md 4.5).
///
/// - `dual_currency_enabled = true`: the home currency button switches between
///   USD and SYP, and forms let the user pick the currency of each entry.
/// - `dual_currency_enabled = false`: the shop works in its `default_currency`
///   only. No currency button, no currency picker.
class DisplayCurrencyController extends ChangeNotifier {
  MovementCurrency _defaultCurrency = MovementCurrency.syp;
  bool _dualEnabled = true;
  int? _sypPerUsd;

  /// The user's choice on the home button. null = follow the default currency.
  MovementCurrency? _choice;

  /// The shop's default currency: new entries start with it.
  MovementCurrency get defaultCurrency => _defaultCurrency;

  bool get dualEnabled => _dualEnabled;

  /// Today's rate, or null before the first rate is entered.
  int? get sypPerUsd => _sypPerUsd;

  /// The currency totals are shown in right now. Pounds need a rate:
  /// without one, totals stay in dollars.
  MovementCurrency get shown {
    final wanted =
        _dualEnabled ? (_choice ?? _defaultCurrency) : _defaultCurrency;
    if (wanted == MovementCurrency.syp && !_hasRate) {
      return MovementCurrency.usd;
    }
    return wanted;
  }

  bool get _hasRate => _sypPerUsd != null && _sypPerUsd! > 0;

  /// Called whenever the profile is loaded or saved in settings.
  void updateProfile({
    required String defaultCurrency,
    required bool dualEnabled,
  }) {
    final currency = movementCurrencyFromCode(defaultCurrency);
    if (currency == _defaultCurrency && dualEnabled == _dualEnabled) return;
    _defaultCurrency = currency;
    _dualEnabled = dualEnabled;
    _choice = null; // a new setting starts from the default again
    notifyListeners();
  }

  /// Called whenever the current exchange rate is loaded or changed.
  void updateRate(int? sypPerUsd) {
    if (sypPerUsd == _sypPerUsd) return;
    _sypPerUsd = sypPerUsd;
    notifyListeners();
  }

  /// The home currency button. Does nothing when the shop uses one currency.
  void toggle() {
    if (!_dualEnabled) return;
    _choice = shown == MovementCurrency.usd
        ? MovementCurrency.syp
        : MovementCurrency.usd;
    notifyListeners();
  }

  /// After logout: the next account starts clean.
  void reset() {
    _defaultCurrency = MovementCurrency.syp;
    _dualEnabled = true;
    _sypPerUsd = null;
    _choice = null;
    notifyListeners();
  }

  /// A non-negative USD-cent total in the shown currency:
  /// "$25.00" or "331,250 ل.س".
  String format(int usdCents) => formatIn(shown, usdCents);

  /// Same, in a given currency (e.g. the currency of a payment being typed).
  /// Pounds without a rate fall back to dollars.
  String formatIn(MovementCurrency currency, int usdCents) {
    if (currency == MovementCurrency.usd || !_hasRate) {
      return formatUsd(usdCents.abs());
    }
    // usd cents × rate = hundredths of a pound; round to whole pounds
    final pounds = (usdCents.abs() * _sypPerUsd! + 50) ~/ 100;
    return '${_group(pounds)} ${AppStrings.sypShort}';
  }

  /// An amount typed in [currency] as USD cents at today's rate (display only;
  /// the server computes the real amount_usd with the rate of the day).
  int usdCentsOf(double amount, MovementCurrency currency) {
    if (currency == MovementCurrency.usd) return (amount * 100).round();
    if (!_hasRate) return 0;
    return (amount * 100 / _sypPerUsd!).round();
  }

  /// A total that can be negative: "+ $120.00", "− 331,250 ل.س".
  String formatSigned(int usdCents) {
    if (usdCents == 0) return format(0);
    final sign = usdCents > 0 ? '+' : AppStrings.minusSign;
    return '$sign ${format(usdCents)}';
  }

  /// An `*_usd` value from the API, without its sign.
  String formatAmount(Decimal amountUsd) =>
      format(usdCentsFromDecimal(amountUsd));

  static String _group(int value) {
    final digits = value.toString();
    final grouped = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) grouped.write(',');
      grouped.write(digits[i]);
    }
    return grouped.toString();
  }
}

/// Puts the controller above the navigator, so pages AND bottom sheets see it.
/// A widget that reads it with `context.money` rebuilds when the currency changes.
class DisplayCurrencyScope extends InheritedNotifier<DisplayCurrencyController> {
  const DisplayCurrencyScope({
    required DisplayCurrencyController controller,
    required super.child,
    super.key,
  }) : super(notifier: controller);

  static DisplayCurrencyController of(BuildContext context) => context
      .dependOnInheritedWidgetOfExactType<DisplayCurrencyScope>()!
      .notifier!;
}

extension DisplayMoneyContext on BuildContext {
  DisplayCurrencyController get money => DisplayCurrencyScope.of(this);
}
