<p align="center">
  <img src="screenshots/banner.png" alt="صالة الحواس Banner" width="100%"/>
</p>

<h1 align="center">🍽️ صالة الحواس — Salon Al-Hawas</h1>

<p align="center">
  <strong>تطبيق توصيل طعام جزائري متكامل</strong><br/>
  <em>A Premium Algerian Food Delivery Application</em>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white" alt="Flutter"/>
  <img src="https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white" alt="Dart"/>
  <img src="https://img.shields.io/badge/Platform-Android%20|%20iOS%20|%20Windows-green" alt="Platforms"/>
  <img src="https://img.shields.io/badge/Language-AR%20|%20FR%20|%20EN-orange" alt="Languages"/>
  <img src="https://img.shields.io/badge/License-MIT-yellow" alt="License"/>
</p>

---

## 📱 لقطات الشاشة — Screenshots

<table>
  <tr>
    <td align="center"><strong>🏠 الرئيسية — Home</strong></td>
    <td align="center"><strong>🛒 سلة المشتريات — Cart</strong></td>
  </tr>
  <tr>
    <td><img src="screenshots/home_screen.png" alt="Home Screen" width="100%"/></td>
    <td><img src="screenshots/cart_screen.png" alt="Cart Screen" width="100%"/></td>
  </tr>
  <tr>
    <td align="center"><strong>🍴 تفاصيل المطعم — Restaurant</strong></td>
    <td align="center"><strong>✨ المزيد قريباً...</strong></td>
  </tr>
  <tr>
    <td><img src="screenshots/restaurant_screen.png" alt="Restaurant Screen" width="100%"/></td>
    <td align="center"><em>🚀 نعمل على إضافة المزيد من الميزات</em></td>
  </tr>
</table>

---

## ✨ المميزات — Features

### 🏠 الشاشات الرئيسية
| الميزة | الوصف |
|--------|-------|
| 🏡 **الرئيسية** | عرض الفئات، المطاعم المميزة، والوجبات الموصى بها |
| 🔍 **الاكتشاف** | البحث عن المطاعم والأطباق حسب الفئة |
| 🛒 **سلة المشتريات** | إدارة الطلبات مع كوبونات الخصم |
| 💳 **الدفع** | إتمام الطلب مع خيارات التوصيل والاستلام |
| 👤 **الملف الشخصي** | إدارة الحساب والإعدادات |

### 🍴 ميزات الطعام
| الميزة | الوصف |
|--------|-------|
| 📋 **تفاصيل المطعم** | قائمة الطعام مع الصور والأسعار |
| ❤️ **المفضلة** | حفظ المطاعم والأطباق المفضلة |
| 📦 **تتبع الطلب** | متابعة حالة الطلب في الوقت الفعلي |
| 📜 **سجل الطلبات** | عرض الطلبات السابقة |
| 💬 **الدردشة** | التواصل مع المطعم |
| ⭐ **التقييم** | تقييم المطاعم والأطباق |

### 🌐 ميزات عامة
- 🌍 **دعم 3 لغات**: العربية 🇩🇿 • الفرنسية 🇫🇷 • الإنجليزية 🇬🇧
- 🎨 **تصميم RTL** كامل للغة العربية
- 💰 **أسعار بالدينار الجزائري** (DZD)
- 🎭 **تصميم عصري** مع تأثيرات وانتقالات سلسة
- 📱 **متعدد المنصات**: Android, iOS, Windows

---

## 🏗️ هيكل المشروع — Project Structure

```
sqd/
├── 📁 assets/
│   └── 📁 translations/       # ملفات الترجمة (AR, FR, EN)
├── 📁 lib/
│   ├── 📁 core/
│   │   ├── app_colors.dart     # نظام الألوان
│   │   ├── app_theme.dart      # السمة والتصميم
│   │   └── 📁 providers/       # إدارة الحالة (Riverpod)
│   │       ├── auth_provider.dart
│   │       ├── cart_provider.dart
│   │       ├── favorites_provider.dart
│   │       ├── location_provider.dart
│   │       ├── navigation_provider.dart
│   │       └── theme_provider.dart
│   ├── 📁 screens/
│   │   ├── 📁 auth/            # تسجيل الدخول والتسجيل
│   │   ├── home_screen.dart
│   │   ├── discovery_screen.dart
│   │   ├── cart_screen.dart
│   │   ├── checkout_screen.dart
│   │   ├── restaurant_detail_screen.dart
│   │   ├── favorites_screen.dart
│   │   ├── order_tracking_screen.dart
│   │   ├── order_history_screen.dart
│   │   ├── chat_screen.dart
│   │   └── profile_screen.dart
│   ├── 📁 widgets/             # المكونات المشتركة
│   │   ├── bottom_nav_bar.dart
│   │   ├── cart_animation_overlay.dart
│   │   ├── language_switcher.dart
│   │   ├── meal_options_sheet.dart
│   │   └── rating_dialog.dart
│   └── main.dart               # نقطة البداية
├── 📁 screenshots/             # لقطات الشاشة
└── pubspec.yaml
```

---

## 🛠️ التقنيات المستخدمة — Tech Stack

| التقنية | الاستخدام |
|---------|-----------|
| **Flutter 3.x** | إطار العمل الرئيسي |
| **Dart 3.x** | لغة البرمجة |
| **Riverpod** | إدارة الحالة |
| **Easy Localization** | دعم اللغات المتعددة |
| **Cached Network Image** | تحميل وتخزين الصور |
| **Google Fonts** | الخطوط العربية والإنجليزية |

---

## 🚀 التشغيل — Getting Started

### المتطلبات
- Flutter SDK 3.x+
- Dart SDK 3.x+

### التثبيت

```bash
# استنساخ المشروع
git clone https://github.com/kadaryoucef/-restaurant-app.git

# الدخول للمجلد
cd -restaurant-app

# تثبيت التبعيات
flutter pub get

# تشغيل التطبيق
flutter run
```

---

## 👨‍💻 المطور — Developer

<p align="center">
  <strong>Youcef Kadar</strong><br/>
  <a href="https://github.com/kadaryoucef">GitHub Profile</a>
</p>

---

<p align="center">
  صنع بـ ❤️ في الجزائر 🇩🇿
  <br/>
  <em>Made with ❤️ in Algeria</em>
</p>
