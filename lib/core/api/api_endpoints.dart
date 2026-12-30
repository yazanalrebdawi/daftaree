class ApiEndpoints {
  const ApiEndpoints._();

  // Auth
  static const String authRegister = 'auth/register';
  static const String authLogin = 'auth/login';
  static const String authMe = 'auth/me';
  static const String authPassword = 'auth/password';
  static const String authLogout = 'auth/logout';

  // Exchange rates
  static const String exchangeRates = 'exchange-rates';
  static const String exchangeRatesCurrent = 'exchange-rates/current';
  static String exchangeRateById(int id) => 'exchange-rates/$id';

  // Customers
  static const String customers = 'customers';
  static const String customersSearch = 'customers/search';
  static String customerById(int id) => 'customers/$id';

  // Transactions
  static const String transactions = 'transactions';
  static String transactionById(int id) => 'transactions/$id';
  static String transactionInvoice(int id) => 'transactions/$id/invoice';

  // Parser
  static const String parserParse = 'parser/parse';

  // Categories
  static const String categories = 'categories';

  // Home & reports
  static const String dashboard = 'dashboard';
  static const String reportsSummary = 'reports/summary';

  // Invoices
  static const String invoices = 'invoices';
  static String invoiceById(int id) => 'invoices/$id';
  static String invoiceCancel(int id) => 'invoices/$id/cancel';
}
