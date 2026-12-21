class ExchangeRateParams {
  const ExchangeRateParams({required this.usdToSyp});

  final String usdToSyp;

  Map<String, dynamic> toJson() => {'usd_to_syp': usdToSyp};
}
