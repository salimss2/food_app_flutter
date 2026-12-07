<div align="center">

# 🍔 FastGrab — Customer Mobile App

**تطبيق العميل لنظام إدارة وتوصيل طلبات المطاعم متعدد البائعين (Multi-Vendor Food Delivery System)**

[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![State Management](https://img.shields.io/badge/State-Provider-6C63FF?style=for-the-badge)](https://pub.dev/packages/provider)
[![Backend](https://img.shields.io/badge/API-Laravel%20REST-FF2D20?style=for-the-badge&logo=laravel&logoColor=white)](https://laravel.com)
[![UI Theme](https://img.shields.io/badge/UI-Dark%20Glassmorphism-1E1A34?style=for-the-badge)](#لغة-التصميم-وتجربة-المستخدم)
[![RTL](https://img.shields.io/badge/Language-Arabic%20RTL-10B981?style=for-the-badge)](#)

</div>

---

## 📑 جدول المحتويات

- [نظرة عامة](#-نظرة-عامة)
- [أبرز المميزات](#-أبرز-المميزات)
- [لغة التصميم وتجربة المستخدم](#-لغة-التصميم-وتجربة-المستخدم)
- [التقنيات والمكتبات المستخدمة](#-التقنيات-والمكتبات-المستخدمة)
- [المعمارية وهيكلية المشروع](#-المعمارية-وهيكلية-المشروع)
- [تكامل واجهة البرمجة (API Endpoints)](#-تكامل-واجهة-البرمجة-api-endpoints)
- [التثبيت والتشغيل المحلي](#-التثبيت-والتشغيل-المحلي)
- [بناء نسخة الإنتاج (Release Build & R8)](#-بناء-نسخة-الإنتاج-release-build--r8)
- [لقطات الشاشة](#-لقطات-الشاشة)
- [خارطة الطريق (Roadmap)](#-خارطة-الطريق-roadmap)
- [المطور والترخيص](#-المطور-والترخيص)

---

## 🌟 نظرة عامة

تطبيق **FastGrab Customer App** هو واجهة العميل لمنظومة توصيل طعام متكاملة متعددة المطاعم، مبني باستخدام **Flutter** ومربوط بخادم خلفي مبني بـ **Laravel REST API**.  
يركز التطبيق على تقديم تجربة مستخدم سلسة وعصرية بتصميم **Dark Glassmorphism** ودعم أصيل للغة العربية (**RTL-First**)، مع معمارية برمجية نظيفة تفصل بين طبقة البيانات، وإدارة الحالة، وواجهات المستخدم.

---

## ✨ أبرز المميزات

### 1. الشاشة الرئيسية ومحرك العروض الترويجية (Dynamic Offers & Banners)
- **شريط عروض متحرك (`CarouselSlider`)**: جلب تلقائي للبنرات النشطة مع تشغيل تلقائي، تكبير للعنصر الأوسط، وتأثير تحميل وهمي (**Shimmer Skeleton**).
- **نافذة تفاصيل ذكية وموحدة (`_showComboOfferDetailsSheet`)**: تفتح بتصميم زجاجي داكن عند النقر على أي بنر، وتتكيف ديناميكياً حسب نوع الإجراء (`clickAction`) القادم من الباك إند:
  - `cart` / `direct_cart`: عرض صورة العرض والسعر المخفض مع زر **"إضافة للسلة"**.
  - `restaurant`: عرض تفاصيل العرض مع زر **"الذهاب للمطعم"** الذي يوجه المستخدم مباشرة إلى صفحة المطعم المستهدف.
  - `coupon`: زر **"نسخ كود الخصم"** لنسخ الكوبون تلقائياً إلى الحافظة مع إشعار تأكيد فوري.
- **استعراض الأقسام والمطاعم**: عرض حالة المطعم (مفتوح/مغلق)، التقييم، والمسافة، والموقع الجغرافي الحالي.

### 2. تفاصيل المطعم وتبويب العروض والتخفيضات
- تبويب مخصص **"العروض والتخفيضات"** داخل شاشة كل مطعم يعرض وجبات الكومبو والخصومات النشطة.
- بطاقات وجبات تعرض نسبة الخصم (مثل `20% خصم`)، السعر الأصلي مشطوباً (`Strikethrough`)، والسعر الجديد بشكل بارز مع زر إضافة سريعة للسلة.

### 3. سلة مشتريات متعددة المطاعم ومحرك تسعير مرن
- دعم إدارة الطلبات عبر `CartProvider` مع مزامنة فورية مع الخادم الخلفي.
- **تثبيت سعر العرض (`priceOverride`)**: حفظ السعر المخفض كسعر وحدة ثابت (`unitPrice`) داخل عناصر السلة لضمان بقاء السعر المخفض دقيقاً عند زيادة الكمية أو إعادة حساب المجموع الفرعي.

### 4. إتمام الطلب ومحرك الكوبونات والخصومات (Promo Code Engine)
- التحقق الفوري من أكواد الخصم عبر الباك إند مع تحويل تلقائي للأحرف الكبيرة (`TextCapitalization.characters`) ومؤشر تحميل مدمج في زر التطبيق.
- قفل حقل الكوبون وتحويل زر **"تطبيق"** إلى **"إزالة"** عند نجاح التحقق، مع عرض رسائل الخطأ العربية الدقيقة من الخادم في حال عدم الصلاحية.
- إعادة حساب لحظية لملخص الفاتورة: **مجموع المنتجات + رسوم التوصيل - قيمة الخصم = الإجمالي النهائي**، مع إرسال `coupon_code` و `discount_amount` ضمن الطلب النهائي.

### 5. نظام الدعم الفني والشكاوى (Support Tickets)
- واجهة مخصصة لإرسال **الاستفسارات (`inquiry`)** أو **الشكاوى (`complaint`)** مع التحقق المسبق من صحة المدخلات (Validation) ومعالجة حالات التحميل والأخطاء عبر `SnackBar`.

### 6. مركز الإشعارات التفاعلي (Interactive Notifications)
- عرض الإشعارات مع تنسيق التواريخ بصيغة محلية عربية مقروءة باستخدام `intl`.
- مطابقة مرنة لأنواع إشعارات الدعم الفني لفتح نافذة منبثقة زجاجية مستقلة (`TicketDetailsBottomSheet`) تعرض رقم التذكرة، حالتها، ونص رد الإدارة الكامل.

### 7. معالجة الشبكة والصور بأمان
- عميل شبكة موحد (`DioClient`) يرفق تلقائياً ترويسات `Authorization: Bearer <token>` و `Accept: application/json` مع تسجيل شامل للأخطاء.
- مساعد تطبيع روابط الصور (`ImageUrlHelper.normalize`) لتصحيح المسارات النسبية ومنع أخطاء تحميل الصور، مع تخزين مؤقت عبر `CachedNetworkImage`.

---

## 🎨 لغة التصميم وتجربة المستخدم

- **السمة البصرية:** الوضع الداكن (**Dark Theme**) مع تأثير الزجاج الضبابي (**Glassmorphism**) عبر خلفيات شبه شفافة (`#1E1A34`) وتأثير `BackdropFilter`.
- **الخطوط والاتجاه:** خط **Cairo** عبر `google_fonts` ودعم كامل لاتجاه اليمين إلى اليسار (**RTL**).
- **الاستجابة للأخطاء والحالات الفارغة:** استخدام هياكل **Shimmer** أثناء التحميل، ومعالجة صامتة أو رسائل واضحة عند انقطاع الاتصال أو غياب البيانات دون انهيار الواجهات.

---

## 🛠️ التقنيات والمكتبات المستخدمة

| الفئة | التقنية / الحزمة | الدور في المشروع |
| :--- | :--- | :--- |
| **إطار العمل** | `Flutter` & `Dart` | بناء التطبيق متعدد المنصات |
| **إدارة الحالة** | `provider` | إدارة حالة العروض، المطاعم، السلة، والدفع |
| **الشبكة والـ API** | `dio` | تنفيذ طلبات HTTP وإدارة الـ Interceptors والأخطاء |
| **التنقل (Routing)** | `go_router` | إدارة المسارات وتمرير البيانات بين الشاشات |
| **الصور والكاش** | `cached_network_image` | عرض وتخزين صور المطاعم والوجبات والبنرات مؤقتاً |
| **العروض المتحركة** | `carousel_slider` | شريط البنرات الترويجية التفاعلي في الرئيسية |
| **الخطوط والتوطين** | `google_fonts`, `intl`, `easy_localization` | خط Cairo وتنسيق التواريخ والعملات بالعربية |
| **تأثيرات التحميل** | `shimmer` | عرض قوالب تحميل سلسة أثناء جلب البيانات |

---

## 🏗️ المعمارية وهيكلية المشروع

يعتمد المشروع على معمارية نظيفة ومعيارية (**Modular Feature-First Architecture**) تفصل بين منطق الأعمال، الشبكة، والواجهات:

```text
lib/
├── core/
│   ├── api/
│   │   ├── dio_client.dart              # إعداد Dio والتوكن والترويسات
│   │   └── endpoints.dart               # جميع روابط الـ API المركزية
│   ├── routing/
│   │   └── app_router.dart              # إعداد مسارات GoRouter
│   └── utils/
│       └── image_url_helper.dart        # تطبيع وتصحيح روابط الصور
├── models/
│   ├── offer_model.dart                 # موديل العروض والبنرات والكومبو
│   └── cart_item.dart                   # موديل عناصر السلة مع priceOverride
├── providers/
│   ├── offers_provider.dart             # جلب البنرات وعروض المطاعم
│   ├── restaurant_provider.dart         # إدارة بيانات وقوائم المطاعم
│   ├── cart_provider.dart               # منطق السلة متعددة المطاعم والتسعير
│   └── support_provider.dart            # إرسال تذاكر الدعم والشكاوى
├── features/
│   ├── home/
│   │   └── presentation/
│   │       └── pages/
│   │           ├── home_screen.dart               # الشاشة الرئيسية + Carousel + BottomSheet
│   │           └── restaurant_detail_screen.dart  # شاشة المطعم + تبويب العروض والتخفيضات
│   ├── cart/
│   │   └── presentation/
│   │       └── pages/
│   │           ├── cart_screen.dart               # سلة المشتريات
│   │           └── checkout_screen.dart           # إتمام الطلب + محرك الكوبونات
│   ├── notifications/
│   │   └── presentation/
│   │       └── pages/
│   │           └── notifications_screen.dart      # الإشعارات + TicketDetailsBottomSheet
│   └── support/
│       └── presentation/
│           └── pages/
│               └── support_ticket_screen.dart     # إرسال الشكاوى والاستفسارات
└── main.dart
```

---

## 🔌 تكامل واجهة البرمجة (API Endpoints)

يتواصل التطبيق مع خادم **Laravel API** عبر نقاط النهاية التالية (مُعرفة في `lib/core/api/endpoints.dart`):

| Method | Endpoint | الوظيفة |
| :--- | :--- | :--- |
| `GET` | `/api/v1/offers/banners` | جلب البنرات والعروض النشطة للشاشة الرئيسية |
| `GET` | `/api/v1/restaurants/{id}/offers` | جلب عروض الكومبو والتخفيضات الخاصة بمطعم محدد |
| `POST` | `/api/v1/cart/add` | إضافة وجبة أو عرض إلى السلة مع السعر المعتمد |
| `POST` | `/api/v1/coupons/validate` | التحقق من كود الخصم وحساب قيمة الخصم والإجمالي |
| `POST` | `/api/v1/orders` | إنشاء وتأكيد الطلب النهائي مع بيانات الكوبون |
| `POST` | `/api/v1/support/tickets` | إرسال شكوى (`complaint`) أو استفسار (`inquiry`) للدعم الفني |

> **ملاحظة:** جميع الطلبات المحمية تُرسل تلقائياً مع ترويسة `Authorization: Bearer <token>` و `Accept: application/json`.

---

## 🚀 التثبيت والتشغيل المحلي

### المتطلبات الأساسية
- **Flutter SDK** (الإصدار 3.x أو أحدث)
- **Dart SDK** (الإصدار 3.x أو أحدث)
- **Android Studio** أو **VS Code** مع إضافات Flutter و Dart
- خادم **Laravel Backend** قيد التشغيل (محلياً أو عبر سحابة/نفق آمن)

### خطوات التشغيل

1. **استنساخ المستودع:**
   ```bash
   git clone [https://github.com/salimss2/customer_app.git](https://github.com/salimss2/customer_app.git)
   cd customer_app
   ```

2. **تثبيت الحزم والاعتماديات:**
   ```bash
   flutter pub get
   ```

3. **ضبط رابط الخادم الأساسي (`Base URL`):**
   افتح الملف `lib/core/api/endpoints.dart` وحدّث قيمة `baseUrl` لتشير إلى عنوان خادم Laravel الخاص بك:
   ```dart
   class Endpoints {
     static const String baseUrl = "[https://your-api-domain.com/api](https://your-api-domain.com/api)";
     // ...
   }
   ```

4. **فحص جودة الكود:**
   ```bash
   flutter analyze
   ```

5. **تشغيل التطبيق:**
   ```bash
   flutter run
   ```

---

## 📦 بناء نسخة الإنتاج (Release Build & R8)

لبناء ملف APK جاهز للإنتاج دون أخطاء تقليص الكود (**R8 / ProGuard**) المرتبطة بمكتبات التسجيل (`org.slf4j`):

1. تأكد من وجود القواعد التالية في `android/app/proguard-rules.pro`:
   ```proguard
   -dontwarn org.slf4j.**
   -keep class org.slf4j.** { *; }

   -keepattributes *Annotation*
   -keepattributes SourceFile,LineNumberTable
   -keep public class * extends java.lang.Exception
   ```

2. تأكد من ربط ملف القواعد (أو تعطيل التقليص للاختبار السريع) داخل `android/app/build.gradle.kts`:
   ```kotlin
   buildTypes {
       release {
           signingConfig = signingConfigs.getByName("release") // أو debug للاختبار
           isMinifyEnabled = true
           isShrinkResources = false
           proguardFiles(
               getDefaultProguardFile("proguard-android-optimize.txt"),
               "proguard-rules.pro"
           )
       }
   }
   ```

3. نفّذ أوامر التنظيف والبناء:
   ```bash
   flutter clean
   flutter pub get
   flutter build apk --release
   ```

سيتم توليد ملف الـ APK في المسار:
`build/app/outputs/flutter-apk/app-release.apk`

---

## 📸 لقطات الشاشة

| الشاشة الرئيسية والعروض | تفاصيل العرض (BottomSheet) | الإشعارات وردود التذاكر |
| :---: | :---: | :---: |
| ![Home Screen](assets/screenshots/home.png) | ![Offer Details](assets/screenshots/offer_sheet.png) | ![Notifications](assets/screenshots/notifications.png) |

*(يمكنك وضع صور شاشتك داخل مجلد `assets/screenshots/` وتحديث الأسماء أعلاه لتظهر تلقائياً في GitHub)*

---

## 🗺️ خارطة الطريق (Roadmap)

- [x] تصميم واجهات Dark Glassmorphism مع دعم كامل للغة العربية (RTL)
- [x] نظام السلة متعددة المطاعم ودورة حياة الطلب الأساسية
- [x] نظام العروض الترويجية والبنرات الديناميكية وتبويب التخفيضات للمطاعم
- [x] تثبيت الأسعار المخفضة (`priceOverride`) في السلة وإتمام الطلب
- [x] محرك كوبونات الخصم والتحقق الفوري في شاشة الدفع
- [x] نظام رفع الشكاوى والاستفسارات ومركز الإشعارات التفاعلي
- [ ] تتبع الطلب المباشر على الخريطة (`flutter_map`) والخط الزمني الحي لحالة الطلب
- [ ] تكامل شطر الطلبات متعدد المطاعم (**Order Splitting**) مع تطبيق المطعم والإدارة
- [ ] تفعيل الإشعارات الفورية اللحظية عبر Firebase Cloud Messaging (FCM)

---

## 👨‍💻 المطور والترخيص

**تطوير:** سالم فهد بكير (**Salem Fahd Bokir**)  
- GitHub: [@salimss2](https://github.com/salimss2)

هذا المشروع مرخّص بموجب رخصة **MIT** — انظر ملف [LICENSE](LICENSE) لمزيد من التفاصيل.
