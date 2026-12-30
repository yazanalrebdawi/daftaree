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
  static const String exchangeRatePromptTitle = 'أدخل سعر الصرف للبدء';
  static const String exchangeRatePromptBody =
      'لا يمكن حفظ أي حركة قبل إدخال السعر';
  static const String homeDailyProfit = 'صافي الربح اليومي';
  static const String homeDailyProfitNote = 'حساباتك واضحة، يومك أربح';
  static const String homeNoMovementsNote = 'لا توجد حركات بعد';
  static const String homeExpensesExceedIncome = 'مصاريف اليوم أكبر من الدخل';
  static const String homeTotalIncome = 'إجمالي الدخل (+)';
  static const String homeTotalExpenses = 'إجمالي المصاريف (−)';
  static const String homeRecentMovements = 'آخر الحركات اليوم';
  static const String homeShowAll = 'عرض الكل';
  static const String allMovementsTitle = 'كل الحركات';
  static const String movementFilter = 'تصفية';
  static const String movementFilterSubtitle = 'اختر الفترة والنوع والعميل';
  static const String movementFilterPeriod = 'الفترة';
  static const String movementFilterFrom = 'من';
  static const String movementFilterTo = 'إلى';
  static const String movementFilterAll = 'الكل';
  static const String movementFilterApply = 'تطبيق';
  static const String movementFilterClear = 'مسح التصفية';
  static const String movementFilterEmpty = 'لا توجد حركات ضمن هذه التصفية';
  static const String newMovement = '+ حركة جديدة';
  static const String newMovementTitle = 'حركة جديدة';
  static const String newMovementSubtitle = 'راجع المعاينة قبل الحفظ';
  static const String movementNoteLabel = 'قلت';
  static const String movementRecordVoice = 'اضغط للتسجيل الصوتي';
  static const String movementStopRecording = 'إيقاف التسجيل';
  static const String movementSpeakHint = 'اضغط على الميكروفون وقل العملية';
  static const String movementListening = 'جارٍ الاستماع... اضغط للإيقاف';
  static const String movementSpeechUnavailable =
      'التعرّف على الصوت غير متاح على هذا الجهاز، اكتب الجملة.';
  static const String movementMicDenied =
      'اسمح للتطبيق باستخدام الميكروفون من إعدادات الجهاز.';
  static const String movementPreviewTitle = 'المعاينة التلقائية';
  static const String movementPreviewHint = 'راجع قبل الحفظ';
  static const String movementAmountLabel = 'المبلغ';
  static const String movementAmountInvalid = 'أدخل مبلغاً أكبر من صفر';
  static const String movementPaymentMethodLabel = 'طريقة الدفع';
  static const String movementPayCash = 'نقداً';
  static const String movementPayCredit = 'دين';
  static const String movementCategoryLabel = 'التصنيف';
  static const String movementCustomerLabel = 'العميل';
  static const String movementDateLabel = 'التاريخ';
  static const String movementEditManually = 'تعديل التفاصيل يدوياً';
  static const String movementAmountAndCurrency = 'المبلغ والعملة';
  static const String movementCustomerHint = '(إلزامي للدين والدفعة)';
  static const String movementDateFutureNote =
      'لا يمكن اختيار تاريخ في المستقبل';
  static const String movementDescriptionLabel = 'الوصف';
  static const String movementVoiceLabel = 'التسجيل الصوتي';
  static const String movementDeleteVoice = 'حذف التسجيل';
  static const String movementRecordNewVoice = 'تسجيل جديد';
  static const String movementTypeLabel = 'النوع';
  static const String movementSave = 'حفظ الحركة';
  static const String movementDetailsTitle = 'تفاصيل الحركة';
  static const String movementExchangeRateUsed = 'سعر الصرف المستخدم';
  static const String movementOriginalSentence = 'الجملة الأصلية';
  static const String movementIssueInvoice = 'إصدار فاتورة';
  static const String movementDelete = 'حذف';
  static const String movementEdit = 'تعديل';
  static const String movementDeleted = 'تم حذف الحركة';
  static const String movementUndo = 'تراجع';
  static const String movementExpenseNote = 'المصروف يُسجَّل دائماً وبلا عميل';
  static const String movementTypeIncome = 'دخل';
  static const String movementTypeExpense = 'مصروف';
  static const String movementTypeCustomerPayment = 'دفعة من عميل';
  static const String incomeCategorySales = 'مبيعات';
  static const String incomeCategoryServices = 'خدمات';
  static const String incomeCategoryOther = 'دخل آخر';
  static const String expenseCategoryRent = 'إيجار';
  static const String expenseCategoryOperations = 'مصاريف تشغيل';
  static const String expenseCategoryGoods = 'شراء بضاعة';
  static const String expenseCategoryWages = 'رواتب وأجور';
  static const String expenseCategoryTransport = 'نقل ومواصلات';
  static const String expenseCategoryMaintenance = 'صيانة وإصلاح';
  static const String expenseCategoryOther = 'مصاريف أخرى';
  static const String sypShort = 'ل.س';
  static const String homeEmptyTitle = 'دفترك بانتظار أول حركة';
  static const String homeEmptyBody =
      'ابدأ بإدخال سعر الصرف، ثم اكتب أول حركة بجملة واحدة';
  static const String homeEmptyFooter = 'سيُطبَّق سعر الصرف أولاً';
  static const String usdCode = 'USD';
  static const String sypCode = 'SYP';
  static const String minusSign = '−';
  static const String timeMorning = 'صباحًا';
  static const String timeEvening = 'مساءً';
  static const List<String> weekdays = [
    'الاثنين',
    'الثلاثاء',
    'الأربعاء',
    'الخميس',
    'الجمعة',
    'السبت',
    'الأحد',
  ];
  static const List<String> months = [
    'كانون الثاني',
    'شباط',
    'آذار',
    'نيسان',
    'أيار',
    'حزيران',
    'تموز',
    'آب',
    'أيلول',
    'تشرين الأول',
    'تشرين الثاني',
    'كانون الأول',
  ];
  static const String paymentCash = 'كاش';
  static const String paymentCredit = 'آجل';

  // Customers
  static const String customersTitle = 'العملاء والمستحقات';
  static const String totalReceivables = 'إجمالي المستحقات';
  static const String customerSearchHint = 'ابحث عن اسم العميل';
  static const String customerSearchTitle = 'بحث عن عميل';
  static const String customerSearchEmpty = 'اكتب اسم العميل للبحث.';
  static const String customersFilterAll = 'الكل';
  static const String customersFilterOwing = 'عليهم مستحقات';
  static const String noCustomersFound = 'لا يوجد عميل بهذا الاسم.';
  static const String customersEmptyTitle = 'لا يوجد عملاء بعد';
  static const String customersEmptyBody =
      'أضف عميلك الأول لتتابع ديونه ودفعاته';
  static const String customersNoneOwing = 'لا يوجد عملاء عليهم مستحقات.';
  static const String customerOwes = 'المستحق على العميل';
  static const String customerCreditSale = 'بيع بالدين';
  static const String customerCashSale = 'بيع نقدي';
  static const String customerStatementPayment = 'دفعة';
  static const String customerEdit = 'تعديل';
  static const String customerDeleteTitlePrefix = 'حذف العميل';
  static const String customerDeleteTitleSuffix = '؟';
  static const String customerDeleteBlocked =
      'لا يمكن حذف العميل لأن عليه دين';
  static const String customerDeleteBlockedAction = 'سجّل دفعاته أولاً.';
  static const String customerDeleteDollar = 'دولار';
  static const String customerDeleteConfirmBody =
      'سيُحذف العميل من قائمتك. حسابه مسدد بالكامل.';
  static const String customerDeleteAction = 'حذف العميل';
  static const String customerDeleteBack = 'تراجع';
  static const String customerDeleteClose = 'إغلاق';
  static const String customerStatementTitle = 'كشف الحساب';
  static const String customerStatementEmptyTitle = 'لا توجد حركات بعد';
  static const String customerStatementEmptyBody =
      'ستظهر هنا مبيعات الدين والدفعات الخاصة بهذا العميل.';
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
  static const String exchangeRateInvalid = 'أدخل سعر صرف أكبر من صفر';
  static const String exchangeRateHistory = 'سجل الأسعار';
  static const String exchangeRateCorrectLast = 'تصحيح آخر سعر';
  static const String exchangeRateHistoryReadOnly = 'للقراءة فقط';
  static const String exchangeRateHistorySubtitle =
      'كل الأسعار السابقة بتاريخها ووقتها. لا يمكن تعديلها أو حذفها.';
  static const String exchangeRateCurrent = 'الحالي';
  static const String exchangeRateHistoryEmpty = 'لا توجد أسعار محفوظة بعد';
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
  static const String customerNameRequired = 'أدخل اسم العميل';
  static const String customerPhoneLabel = 'رقم الهاتف (اختياري)';
  static const String customerPhoneHint = '09xx xxx xxx';
  static const String newCustomerNote =
      'يبدأ حساب العميل برصيد 0.00\$، وتضاف المستحقات مع الحركات الآجلة.';
  static const String addCustomerSubmit = 'إضافة العميل';
  static const String editCustomerTitle = 'تعديل العميل';
  static const String editCustomerSubtitle = 'حدّث الاسم أو رقم الهاتف';
  static const String customersRetry = 'حاول مرة أخرى';
  static const String homeRetry = 'حاول مرة أخرى';
  static const String movementParse = 'تحليل';
  static const String movementCustomerRequired = 'اختر العميل';
  static const String movementNoCustomer = 'بدون عميل';
  static const String movementPickCustomer = 'اختر العميل أو أضف اسماً جديداً';

  // Reports
  static const String reportsTitle = 'التقارير';
  static const String reportsRetry = 'حاول مرة أخرى';
  static const String periodWeekly = 'أسبوعي';
  static const String periodMonthly = 'شهري';
  static const String periodThisWeek = 'هذا الأسبوع';
  static const String reportPeriodEmptyTitle = 'لا توجد حركات في هذه الفترة';
  static const String reportPeriodEmptyBody =
      'اختر فترة أخرى أو سجّل حركة جديدة.';
  static const String profitThisWeek = 'أرباح هذا الأسبوع';
  static const String profitThisMonth = 'أرباح هذا الشهر';
  static const String incomeAndExpenses = 'الدخل والمصاريف';
  static const String incomeLabel = 'الدخل';
  static const String expenseLabel = 'المصاريف';
  static const String expensesByCategory = 'المصروف حسب التصنيف';
  static const String debtsCurrentTitle = 'ديون العملاء الحالية';
  static const String debtsDueNow = 'المستحق الآن.';
  static const String debtsEnteredPeriod = 'دخل الفترة';
  static const String totalDebtsLabel = 'إجمالي الديون';

  // Invoices
  static const String invoicesTitle = 'الفواتير';
  static const String invoicesSubtitle = 'فاتورة مرقمة، مشاركة أسرع.';
  static const String newInvoice = 'فاتورة +';
  static const String newInvoiceAction = 'فاتورة جديدة +';
  static const String invoicesEmptyTitle = 'لا توجد فواتير بعد.';
  static const String invoicesEmptyBody =
      'أصدر أول فاتورة من زر «فاتورة جديدة» أو من تفاصيل عملية بيع.';
  static const String newInvoiceTitle = 'فاتورة جديدة';
  static const String newInvoiceSubtitle =
      'إصدار الفاتورة يسجّل البيع أيضاً. يحتاج اتصالاً بالخادم.';
  static const String invoiceIssue = 'إصدار الفاتورة';
  static const String invoiceCustomerRequired = 'أدخل اسم العميل';
  static const String invoiceCreditCustomerRequired =
      'البيع بالدين يحتاج اسم العميل.';
  static const String invoiceCustomerOptional = 'اختياري للبيع النقدي';
  static const String invoicesRetry = 'حاول مرة أخرى';
  static const String invoicePartial = 'مدفوعة جزئياً';
  static const String invoiceFromSaleTitle = 'فاتورة لهذا البيع';
  static const String invoiceFromSaleSubtitle =
      'مجموع البنود يجب أن يساوي مبلغ البيع.';
  static const String invoiceOpen = 'عرض الفاتورة';
  static const String invoiceDescriptionRequired = 'أدخل وصف البند';
  static const String invoiceQuantityInvalid = 'أدخل كمية أكبر من صفر';
  static const String invoicePriceInvalid = 'أدخل سعر الوحدة';
  static const String invoiceQuantityHint = '1';
  static const String invoicePriceHint = '0.00';
  static const String latestInvoices = 'آخر الفواتير';
  static const String paidInvoicesFilter = 'المدفوعة';
  static const String salesInvoice = 'فاتورة مبيعات';
  static const String invoicePaid = '✓ مدفوعة';
  static const String invoiceUnpaid = 'غير مدفوعة';
  static const String invoiceStatusPaid = 'مدفوعة';
  static const String invoiceVoided = 'ملغاة';
  static const String invoiceCustomerLabel = 'العميل';
  static const String invoiceTotalLabel = 'الإجمالي';
  static const String invoiceDetailsTitlePrefix = 'فاتورة';
  static const String invoiceDateLabel = 'التاريخ';
  static const String invoiceDescriptionLabel = 'الوصف';
  static const String invoiceQuantityLabel = 'الكمية';
  static const String invoiceUnitPriceLabel = 'سعر الوحدة';
  static const String invoiceSumLabel = 'المجموع';
  static const String invoiceCurrencyLabel = 'العملة';
  static const String invoiceCurrencyUsd = 'دولار (USD)';
  static const String invoiceCurrencySyp = 'ليرة (SYP)';
  static const String invoiceStatusLabel = 'الحالة';
  static const String invoiceRemainingLabel = 'المتبقي';
  static const String invoiceRemainingEmpty = '—';
  static const String invoiceCancelAction = 'إلغاء الفاتورة';
  static const String invoiceCancelTitleSuffix = '؟';
  static const String invoiceCancelNotice =
      'سيُحذف البيع من الدفتر وتبقى الفاتورة برقمها كملغاة.';
  static const String invoiceCancelBack = 'تراجع';
  static const String invoiceCancelBlocked = 'لا يمكن تنفيذ العملية، دفعات العميل';
  static const String invoiceCancelBlockedTail =
      'ستصبح أكبر من دينه. عدّل دفعاته أولاً.';
  static const String invoiceViewPayments = 'عرض دفعات';
  static const String invoiceCancelClose = 'إغلاق';
  static const String invoiceVoidedBannerPrefix = 'أُلغيت هذه الفاتورة في';
  static const String invoiceVoidedBannerBody =
      'حُذف البيع من الدفتر وبقي الرقم.';
  static const String invoicePdfFailed = 'تعذر إنشاء ملف PDF.';
  static const String invoiceWhatsAppUnavailable =
      'واتساب غير متاح على هذا الجهاز.';
  static const String invoicesFilterEmpty = 'لا توجد فواتير في هذا التصنيف.';
  static const String invoiceQuantityTimesPrice = '×';
  static const String shareDirectlyHint = 'شارك الفاتورة مباشرة مع العميل';
  static const String shareWhatsApp = 'مشاركة WhatsApp';
  static const String exportPdf = 'تصدير PDF';
  static const String printReadyNote =
      'نسخة واضحة للطباعة أو الإرسال، بدون خطوات إضافية.';

  // Settings
  static const String settingsTitle = 'الإعدادات';
  static const String shopSection = 'المحل';
  static const String ownerNameLabel = 'اسم صاحب المحل (اختياري)';
  static const String ownerNameHint = 'مثال: أبو أحمد';
  static const String settingsPhoneLabel = 'رقم الهاتف';
  static const String phoneLockedHint =
      'رقم الهاتف هو هوية الدخول ولا يمكن تغييره';
  static const String currencySection = 'العملة';
  static const String currencyChangeNote =
      'تغيير العملة لا يغيّر الحركات المحفوظة';
  static const String changePassword = 'تغيير كلمة السر';
  static const String saveChanges = 'حفظ التغييرات';
  static const String accountSection = 'الحساب';
  static const String logout = 'تسجيل الخروج';
  static const String logoutConfirmTitle = 'تسجيل الخروج؟';
  static const String logoutConfirmBody =
      'هل تريد تسجيل الخروج من هذا الجهاز؟';
  static const String logoutConfirmBack = 'تراجع';
  static const String deleteAccount = 'حذف الحساب';
  static const String deleteAccountNote = 'لا يمكن التراجع عن حذف الحساب.';
  static const String deleteAccountTitle = 'حذف الحساب؟';
  static const String deleteAccountConfirmBody =
      'سيتم حذف الحساب وكل بيانات المحل نهائياً. أدخل كلمة السر للتأكيد.';
  static const String deleteAccountAction = 'حذف الحساب';
  static const String deleteAccountBack = 'تراجع';
  static const String currentPasswordLabel = 'كلمة السر الحالية';
  static const String newPasswordLabel = 'كلمة السر الجديدة';
  static const String confirmNewPasswordLabel = 'تأكيد كلمة السر الجديدة';
  static const String passwordMinLengthHint = '8 أحرف على الأقل';
  static const String passwordConfirmMismatch =
      'تأكيد كلمة المرور غير متطابق';
  static const String passwordChanged = 'تم تغيير كلمة السر';
  static const String settingsSaved = 'تم الحفظ';
  static const String settingsRetry = 'حاول مرة أخرى';

  static const String commonLoading = 'جارٍ التحميل';
  static const String toastSomethingWentWrong = 'حدث خطأ، حاول مرة أخرى';
  static const String toastSuccess = 'تم بنجاح';
  static const String toastWarning = 'تنبيه';
}
