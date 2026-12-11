# medical_appointment_app

کلاینت Flutter (قدم اول: ورود با OTP و تکمیل پروفایل). قرارداد API: سند `claude/api-contract.md` در پروژه.

> این کد هنوز **compile و تست نشده** است (Flutter SDK در محیط ساخت در دسترس نبود).

## پیش‌نیاز
Flutter 3.50.x (Dart 3.14). حداقل: Flutter 3.47 / Dart 3.13.

## اجرا (Windows, PowerShell)
در پوشه‌ی پروژه:

```powershell
flutter --version
flutter create . --platforms=android,web --org net.talaei --project-name medical_appointment_app
flutter pub get
dart run build_runner build
flutter analyze
flutter test
flutter run -d chrome
flutter run                      # گوشی یا emulator اندروید
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:8000/api
```

`org` را پیش از اولین انتشار قطعی کنید؛ بعداً شناسه‌ی اپ در بازار عوض نمی‌شود.

## تنظیم اندروید (بعد از `flutter create`)
در `android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.INTERNET"/>
<application android:allowBackup="false" ...>
```

- بدون permission اول، build نسخه‌ی release به شبکه وصل نمی‌شود.
- `allowBackup="false"` از خطای کلید `flutter_secure_storage` بعد از restore جلوگیری می‌کند.
- `minSdk` باید حداقل 24 باشد.
- آدرس `http://10.0.2.2` برای توسعه به `android:usesCleartextTraffic="true"` در manifest پوشه‌ی `debug` نیاز دارد.

## ساختار
```
lib/core        config، network (dio, interceptor, ApiFailure)، storage، utils
lib/features    auth / profile / home   (data -> application -> presentation)
lib/router      go_router و redirect
test            unit و widget با adapter جعلی dio
```

## مفاهیم
- **Riverpod**: `Provider` برای وابستگی‌ها (مثل DI container، با override در تست). `Notifier` نگه‌دارنده‌ی state است؛ `ref.watch` در `build` برای rebuild و `ref.read` در eventها. `autoDispose` state را با بسته شدن صفحه پاک می‌کند و بعد از هر `await` باید `ref.mounted` بررسی شود.
- **go_router**: صفحه‌ها `Navigator.push` نمی‌کنند. فقط `SessionState` عوض می‌شود و `sessionRedirect` مقصد را تعیین می‌کند (شبیه middleware).
- **freezed**: از classهای کوتاه، `==`، `copyWith` و `fromJson` تولید می‌کند. `sealed` یعنی `switch` باید همه‌ی حالت‌ها را پوشش دهد. بعد از تغییر مدل‌ها `dart run build_runner build` (یا `watch`) را اجرا کنید.

## وب (PWA)
- API باید CORS مجاز بدهد؛ `flutter_secure_storage` فقط روی HTTPS یا localhost کار می‌کند و روی وب امنیت Keystore را ندارد.
- برای خواندن `Retry-After` در مرورگر باید در Laravel `exposed_headers` تنظیم شود؛ فعلاً از `retry_after` بدنه یا ۶۰ ثانیه استفاده می‌شود.

## فونت
Vazirmatn 33.0.3، مجوز OFL (`assets/fonts/OFL.txt`).
