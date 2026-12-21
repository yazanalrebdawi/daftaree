/// Ways a movement can be recorded. API types are `income`, `expense`, and `payment`.
enum MovementType { income, expense, customerPayment }

enum PaymentMethod { cash, credit }

enum MovementCurrency { usd, syp }

String movementTypeCode(MovementType type) => switch (type) {
      MovementType.income => 'income',
      MovementType.expense => 'expense',
      MovementType.customerPayment => 'payment',
    };

MovementType movementTypeFromCode(String type) => switch (type) {
      'expense' => MovementType.expense,
      'payment' => MovementType.customerPayment,
      _ => MovementType.income,
    };

String paymentMethodCode(PaymentMethod method) => switch (method) {
      PaymentMethod.cash => 'cash',
      PaymentMethod.credit => 'credit',
    };

PaymentMethod paymentMethodFromCode(String method) =>
    method == 'credit' ? PaymentMethod.credit : PaymentMethod.cash;

String movementCurrencyCode(MovementCurrency currency) => switch (currency) {
      MovementCurrency.usd => 'USD',
      MovementCurrency.syp => 'SYP',
    };

MovementCurrency movementCurrencyFromCode(String currency) =>
    currency.toUpperCase() == 'SYP'
        ? MovementCurrency.syp
        : MovementCurrency.usd;
