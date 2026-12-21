class RegisterParams {
  const RegisterParams({
    required this.shopName,
    required this.phone,
    required this.password,
    required this.passwordConfirmation,
    this.name,
    this.defaultCurrency,
    this.dualCurrencyEnabled,
  });

  final String shopName;
  final String phone;
  final String password;
  final String passwordConfirmation;
  final String? name;
  final String? defaultCurrency;
  final bool? dualCurrencyEnabled;

  Map<String, dynamic> toJson() => {
        'shop_name': shopName,
        'phone': phone,
        'password': password,
        'password_confirmation': passwordConfirmation,
        if (name != null) 'name': name,
        if (defaultCurrency != null) 'default_currency': defaultCurrency,
        if (dualCurrencyEnabled != null)
          'dual_currency_enabled': dualCurrencyEnabled,
      };
}
