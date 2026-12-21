/// Shop base currency. API values are `SYP` and `USD`.
enum BaseCurrency { syp, usd }

String baseCurrencyCode(BaseCurrency currency) => switch (currency) {
      BaseCurrency.syp => 'SYP',
      BaseCurrency.usd => 'USD',
    };

BaseCurrency baseCurrencyFromCode(String code) =>
    code.toUpperCase() == 'USD' ? BaseCurrency.usd : BaseCurrency.syp;
