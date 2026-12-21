import 'package:daftare/features/auth/domain/entities/base_currency.dart';
import 'package:daftare/features/settings/domain/entities/shop_profile.dart';

const ShopProfile sampleShopProfile = ShopProfile(
  shopName: 'دكان أبو أحمد',
  ownerName: '',
  phone: '0912 345 678',
  currency: BaseCurrency.syp,
  dualCurrencyEnabled: true,
);
