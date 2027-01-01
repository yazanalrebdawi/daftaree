# إصلاحات الربط مع الخادم (fix/backend-integration)

راجعنا التطبيق مقابل الخادم (`docs/api.ar.md` في مستودع الخادم). هذه التعديلات، وكل واحد منها صغير ومستقل.

## 1. البحث عن العملاء كان يعطي 404 🔴

- `customers/search` غير موجود في الخادم. البحث هو `GET /customers?search=...`.
- `customers_remote_data_source_impl.dart`: صار يستدعي `ApiEndpoints.customers`، وحُذف `customersSearch` من `api_endpoints.dart`.
- `CustomersSearchPageModel` يقرأ `data` و`meta` أصلاً، فلم يتغيّر.

## 2. الميكروفون: الكلام يصير نصاً ثم يُحلَّل 🔴

- قبل: كان الزر يسجّل ملف `.m4a` فقط، ولا يصل الكلام إلى المحلل.
- الآن (`movement_note_field.dart`): حزمة `speech_to_text` تحوّل الكلام إلى نص **على الهاتف** بالعربية (`ar_SY` إن وُجدت، وإلا أي عربية).
  - النص يظهر في حقل "قلت" أثناء الكلام.
  - عند التوقف يُرسل تلقائياً إلى `POST /parser/parse` (نفس طريق الجملة المكتوبة).
  - لا يُرسل أي صوت للخادم.
- `pubspec.yaml`: أُضيف `speech_to_text: ^7.0.0`.
- Android: أُضيف `android.speech.RecognitionService` داخل `<queries>` (ضروري من Android 11).
- iOS: أُضيف `NSMicrophoneUsageDescription` و`NSSpeechRecognitionUsageDescription` إلى `Info.plist`.
- رسائل عربية: "جارٍ الاستماع..."، و"التعرّف على الصوت غير متاح"، و"اسمح للتطبيق باستخدام الميكروفون".
- الملاحظة الصوتية في تعديل الحركة (`edit_voice_note.dart`) بقيت كما هي.

## 3. زر العملة والعرض بالليرة 🟡

ملف جديد `lib/core/currency/display_currency.dart` (`DisplayCurrencyController`):

| | `dual_currency_enabled = true` | `false` |
|---|---|---|
| زر العملة في الرئيسية | ظاهر، يبدّل $ ⇄ ل.س | مخفي |
| المجاميع | تبدأ بـ `default_currency`، ثم ما يختاره الزر | `default_currency` دائماً |
| نماذج حركة / دفعة / فاتورة جديدة | تبدأ بـ `default_currency` ويمكن تغييرها | `default_currency` فقط، بلا اختيار |

- العرض بالليرة = `amount_usd × سعر اليوم` (عرض فقط، لا شيء يُرسل للخادم). بلا سعر صرف تبقى المجاميع بالدولار.
- `HomePage` يملأ الـ controller من `SettingsBloc` (الملف الشخصي) و`ExchangeRateBloc` (السعر)، فيتحدّث فور الحفظ في الإعدادات. ويُصفَّر عند الخروج.
- `DisplayCurrencyScope` فوق الـ Navigator (في `datafee_app.dart`)، فتراه الصفحات والـ bottom sheets: `context.money.format(cents)`.
- الويدجتات التي تعرض مجاميع صارت تستخدمه: بطاقة ربح اليوم، أقسام الأيام، بطاقة الحركة، بطاقات العملاء وإجمالي الديون، وبطاقات التقارير.
- `home_header.dart`: الزر يعرض USD / SYP ويبدّل. تعديل سعر الصرف ما زال من شريط السعر ومن الإعدادات.
- `new_movement_sheet.dart`: العملة الأولية = `default_currency` (كانت USD ثابتة).
- `new_invoice_form.dart`: كان يقرأ `AppManagerBloc.state.user` وهو `null` بعد إعادة فتح التطبيق؛ صار يقرأ من الـ controller.
- `receive_payment_form.dart`: كانت الدفعة بالدولار دائماً؛ صار فيها اختيار عملة (عند تفعيل العملتين)، والمتبقي يُعرض بعملة الدفعة.
- `movement_preview.dart` و`manual_movement_sheet.dart`: اختيار العملة مخفي عند `dual = false`.

## 4. وصف الحركة 🟡

`new_movement_sheet._save` كان يرسل الجملة كاملة في `description`. الآن:
- `description` = الوصف القصير من المحلل (مثل "بيع قماش")، أو الجملة إذا لم يُستخدم المحلل.
- `raw_input` = الجملة كما قالها/كتبها المستخدم (الخادم يقيس دقة المحلل منها).

## 5. رسائل الأخطاء بالعربي 🟡

- `failures.dart`: بدل `Internet error` / `Server error`... صارت رسائل عربية. رسالة الخادم (عربية أصلاً) تبقى هي المعروضة لأخطاء 4xx، و`errorCode` = رمز HTTP.
- `exception_extension.dart`: كل الرسائل الإنجليزية الافتراضية صارت عربية.

## 6. عنوان الخادم 🟡

- `api_config.dart`: لا عنوان IP ثابت. الافتراضي `http://10.0.2.2:8000/api/` (المحاكي يرى الحاسوب بهذا العنوان).
- لهاتف حقيقي على نفس الشبكة:

```
flutter run --dart-define=API_URL=http://192.168.1.5:8000/api/
```

  وعلى الحاسوب: `php artisan serve --host=0.0.0.0 --port=8000`.
- `AndroidManifest.xml`: `android:usesCleartextTraffic="true"`، لأن Android يمنع `http://` بدونها (عند الرفع على خادم https يمكن حذفه).

## ما بقي (لم يُنفّذ هنا)

- **طابور الحركات بدون إنترنت:** `client_uuid` يُرسل، لكن لا يوجد طابور يحفظ الحركة ويعيد إرسالها. ميزة كاملة تحتاج قراراً (تخزين محلي + إعادة الإرسال عند عودة الاتصال).
- **`AppManagerLoggedIn` بعد إعادة الفتح بلا user:** لم يعد يؤثر على العملة، لكن من الأفضل تحميل `GET /auth/me` عند الاستعادة.

## للتجربة

- حساب تجريبي فيه بيانات شهرين: الهاتف `0999999999`، كلمة المرور `daftari123` (على الخادم: `php artisan db:seed --class=DemoSeeder`).
- جرّب: تبديل العملة في الرئيسية؛ إيقاف "العملتين" من الإعدادات (يختفي الزر واختيار العملة)؛ البحث عن عميل في نافذة الحركة؛ الميكروفون: "بعت قماش لأحمد بخمسة وعشرين دولار".
