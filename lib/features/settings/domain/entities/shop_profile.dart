import 'package:equatable/equatable.dart';
import 'package:daftare/features/auth/domain/entities/base_currency.dart';

/// Shop details shown on settings and the home header.
class ShopProfile extends Equatable {
  const ShopProfile({
    required this.shopName,
    required this.ownerName,
    required this.phone,
    required this.currency,
    required this.dualCurrencyEnabled,
  });

  final String shopName;
  final String ownerName;
  final String phone;
  final BaseCurrency currency;
  final bool dualCurrencyEnabled;

  ShopProfile copyWith({
    String? shopName,
    String? ownerName,
    String? phone,
    BaseCurrency? currency,
    bool? dualCurrencyEnabled,
  }) {
    return ShopProfile(
      shopName: shopName ?? this.shopName,
      ownerName: ownerName ?? this.ownerName,
      phone: phone ?? this.phone,
      currency: currency ?? this.currency,
      dualCurrencyEnabled: dualCurrencyEnabled ?? this.dualCurrencyEnabled,
    );
  }

  @override
  List<Object?> get props => [
        shopName,
        ownerName,
        phone,
        currency,
        dualCurrencyEnabled,
      ];
}
