class UpdateProfileParams {
  const UpdateProfileParams({
    this.shopName,
    this.name,
    this.clearName = false,
    this.defaultCurrency,
    this.dualCurrencyEnabled,
  });

  final String? shopName;
  final String? name;
  final bool clearName;
  final String? defaultCurrency;
  final bool? dualCurrencyEnabled;

  Map<String, dynamic> toJson() => {
        if (shopName != null) 'shop_name': shopName,
        if (clearName) 'name': null,
        if (!clearName && name != null) 'name': name,
        if (defaultCurrency != null) 'default_currency': defaultCurrency,
        if (dualCurrencyEnabled != null)
          'dual_currency_enabled': dualCurrencyEnabled,
      };
}
