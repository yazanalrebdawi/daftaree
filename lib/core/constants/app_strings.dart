/// User-facing Arabic strings. Each key is defined once here.
abstract final class AppStrings {
  static const String appName = 'دفتري';

  // Register
  static const String registerTitle = 'أهلًا بشغلك الجديد';
  static const String registerSubtitle = 'أنشئ حسابك وابدأ بتسجيل حركاتك.';
  static const String registerButton = 'بدء استخدام دفتري';
  static const String shopNameLabel = 'اسم المحل / النشاط التجاري';
  static const String shopNameHint = 'مثال: دكان أبو أحمد';
  static const String currencyLabel = 'العملة الأساسية للحساب';
  static const String currencySyp = 'ليرة سورية';
  static const String currencyUsd = 'دولار أمريكي';
  static const String dualCurrencyTitle = 'تفعيل المحاسبة ثنائية العملة';
  static const String dualCurrencySubtitle = 'تحويل تلقائي حسب سعر الصرف';
  static const String hasAccount = 'لديّ حساب بالفعل';

  // Login
  static const String loginTitle = 'مرحبًا بعودتك';
  static const String loginSubtitle =
      'سجّل الدخول لمتابعة دفترك. بياناتك محفوظة وحساباتك معك دائماً.';
  static const String loginButton = 'تسجيل الدخول';
  static const String forgotPassword = 'نسيت كلمة السر؟';
  static const String noAccountPrompt = 'ما عندي حساب؟';
  static const String createAccount = 'إنشاء حساب';

  // Shared fields
  static const String phoneLabel = 'رقم الهاتف المحمول';
  static const String phoneHint = '912 345 678';
  static const String passwordLabel = 'كلمة السر';
  static const String passwordHint = '••••••••';
  static const String passwordConfirmLabel = 'تأكيد كلمة السر';

  // Validation
  static const String phoneRequired = 'أدخل رقم الهاتف';
  static const String phoneInvalid = 'أدخل 9 أرقام بعد +963';
  static const String passwordRequired = 'أدخل كلمة السر';
  static const String passwordTooShort =
      'كلمة السر قصيرة. استخدم 8 أحرف على الأقل';
  static const String passwordConfirmRequired = 'أكد كلمة السر';
  static const String passwordMismatch = 'كلمتا السر غير متطابقتين';
  static const String shopNameRequired = 'أدخل اسم المحل';

  // Navigation
  static const String navHome = 'الرئيسية';
  static const String navCustomers = 'العملاء';
  static const String navInvoices = 'الفواتير';
  static const String navReports = 'التقارير';
  static const String comingSoon = 'قريبًا';

  // Notifications
  static const String notificationChannelName = 'إشعارات دفتري';

  // Home
  static const String homeOnlineStatus = 'متصل • اليوم';
  static const String homeExchangeRateLabel = 'سعر الصرف المعتمد';
  static const String homeDailyProfit = 'صافي الربح اليومي';
  static const String homeDailyProfitNote = 'حساباتك واضحة، يومك أربح';
  static const String homeTotalIncome = 'إجمالي الدخل (+)';
  static const String homeTotalExpenses = 'إجمالي المصاريف (−)';
  static const String homeRecentMovements = 'آخر الحركات اليوم';
  static const String homeShowAll = 'عرض الكل';
  static const String newMovement = '+ حركة جديدة';
  static const String homeEmptyTitle = 'دفترك بانتظار أول حركة';
  static const String homeEmptyBody =
      'لم تسجل أي حركة اليوم. اضغط على زر «+ حركة جديدة» لتبدأ.';
  static const String homeEmptyFooter = 'كل دخل ومصروف، بمكان واحد.';
  static const String usdCode = 'USD';
  static const String sypCode = 'SYP';
  static const String minusSign = '−';
  static const String timeMorning = 'صباحًا';
  static const String timeEvening = 'مساءً';
  static const String paymentCash = 'كاش';
  static const String paymentCredit = 'آجل';

  // Customers
  static const String customersTitle = 'العملاء والمستحقات';
  static const String totalReceivables = 'إجمالي المستحقات';
  static const String customerSearchHint = 'ابحث عن اسم العميل';
  static const String customersFilterLabel = 'الكل / عليهم مستحقات';
  static const String customersCountUnit = 'عملاء';
  static const String noCustomersFound = 'لا يوجد عميل بهذا الاسم.';
  static const String lastMovementPrefix = 'آخر حركة:';
  static const String lastMovementToday = 'اليوم';
  static const String lastMovementYesterday = 'أمس';
  static const String lastMovementTwoDaysAgo = 'منذ يومين';
  static const String lastMovementDaysAgo = 'منذ';
  static const String daysUnit = 'أيام';
  static const String settledInFull = 'الحساب مسدد بالكامل';
  static const String settledMark = '✓ مسدد';
  static const String recordPayment = 'تسجيل دفعة';
  static const String addCustomer = '+ إضافة عميل جديد';

  // Bottom sheets
  static const String exchangeRateSheetTitle = 'سعر الصرف';
  static const String exchangeRateSheetSubtitle =
      'حوّل بين الليرة والدولار بثقة';
  static const String exchangeRateFieldLabel = 'قيمة الدولار بالليرة السورية';
  static const String exchangeRateNote =
      'أدخل سعر الصرف الذي تعتمد عليه في محلك.';
  static const String exchangeRateInfo =
      'يتغير عرض المبالغ عند تبديل العملة، وتبقى قيمة الحركة وسعرها الأصلي محفوظين.';
  static const String saveExchangeRate = 'حفظ سعر الصرف';
  static const String paymentOutstandingNow = 'المستحق حاليًا';
  static const String paymentAmountLabel = 'المبلغ المقبوض (USD)';
  static const String paymentAmountHint = '0.00';
  static const String paymentMethodFieldLabel = 'طريقة الدفع';
  static const String paymentRemainingAfter = 'المتبقي بعد التسديد:';
  static const String savePayment = 'حفظ الدفعة';
  static const String newCustomerTitle = 'إضافة عميل جديد';
  static const String newCustomerSubtitle = 'حلي مستحقاتك مرتبة من أول يوم';
  static const String customerNameLabel = 'اسم العميل';
  static const String customerNameHint = 'أدخل اسم العميل';
  static const String customerPhoneLabel = 'رقم الهاتف (اختياري)';
  static const String customerPhoneHint = '09xx xxx xxx';
  static const String newCustomerNote =
      'يبدأ حساب العميل برصيد 0.00\$، وتضاف المستحقات مع الحركات الآجلة.';
  static const String addCustomerSubmit = 'إضافة العميل';

  // Reports
  static const String reportsTitle = 'التقارير';
  static const String periodWeekly = 'أسبوعي';
  static const String periodMonthly = 'شهري';
  static const String periodThisWeek = 'هذا الأسبوع';
  static const String profitThisWeek = 'أرباح هذا الأسبوع';
  static const String profitThisMonth = 'أرباح هذا الشهر';
  static const String incomeAndExpenses = 'الدخل والمصاريف';
  static const String incomeLabel = 'الدخل';
  static const String expenseLabel = 'المصاريف';
  static const String totalDebtsLabel = 'إجمالي الديون';

  // Invoices
  static const String invoicesTitle = 'الفواتير';
  static const String invoicesSubtitle = 'فاتورة مرقمة، مشاركة أسرع.';
  static const String latestInvoices = 'آخر الفواتير';
  static const String paidInvoicesFilter = 'المدفوعة';
  static const String salesInvoice = 'فاتورة مبيعات';
  static const String invoicePaid = '✓ مدفوعة';
  static const String invoiceUnpaid = 'غير مدفوعة';
  static const String invoiceCustomerLabel = 'العميل';
  static const String invoiceTotalLabel = 'الإجمالي';
  static const String invoiceQuantityTimesPrice = '×';
  static const String shareDirectlyHint = 'شارك الفاتورة مباشرة مع العميل';
  static const String shareWhatsApp = 'مشاركة WhatsApp';
  static const String exportPdf = 'تصدير PDF';
  static const String printReadyNote =
      'نسخة واضحة للطباعة أو الإرسال، بدون خطوات إضافية.';
}
