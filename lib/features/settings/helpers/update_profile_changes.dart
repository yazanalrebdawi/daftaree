import 'package:daftare/features/auth/data/models/user_model.dart';
import 'package:daftare/features/auth/helpers/base_currency.dart';
import 'package:daftare/features/auth/params/update_profile_params.dart';

/// Builds a `PUT /auth/me` body with only the fields that changed.
/// Returns null when the form matches the saved profile.
UpdateProfileParams? updateProfileChanges({
  required UserModel saved,
  required String shopName,
  required String ownerName,
  required BaseCurrency currency,
  required bool dualCurrencyEnabled,
}) {
  final trimmedShop = shopName.trim();
  final owner = ownerName.trim();
  final savedOwner = saved.name?.trim() ?? '';
  final currencyCode = baseCurrencyCode(currency);

  final shopChanged = trimmedShop != saved.shopName;
  final ownerChanged = owner != savedOwner;
  final currencyChanged = currencyCode != saved.defaultCurrency;
  final dualChanged = dualCurrencyEnabled != saved.dualCurrencyEnabled;

  if (!shopChanged && !ownerChanged && !currencyChanged && !dualChanged) {
    return null;
  }

  return UpdateProfileParams(
    shopName: shopChanged ? trimmedShop : null,
    name: ownerChanged && owner.isNotEmpty ? owner : null,
    clearName: ownerChanged && owner.isEmpty,
    defaultCurrency: currencyChanged ? currencyCode : null,
    dualCurrencyEnabled: dualChanged ? dualCurrencyEnabled : null,
  );
}
