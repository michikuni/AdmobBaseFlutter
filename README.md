# AdmobBase (Flutter) — Android + iOS + AdMob starter

Bản Flutter của AdmobBase (Kotlin/Compose), chỉ nhắm **Android và iOS**. Cùng luồng mở app
**Splash → Choose Language → Native Full → Onboarding → Interstitial → Start → Home** chạy giống nhau
trên cả 2 nền tảng, cùng bộ key Remote Config, cùng 24 layout native (`type_layout`).

Stack: Flutter 3.44 / Dart 3.12, `flutter_bloc` (Cubit), `go_router`, `google_mobile_ads` 9.x
(UMP có sẵn), Firebase (Analytics / Crashlytics / Remote Config / FCM), `app_tracking_transparency`.
iOS dùng **Swift Package Manager** (không cần CocoaPods). Build debug/profile luôn dùng **ID test**.

## Flow
```
Cold start ─▶ Splash (chờ Remote Config ≤3s ─▶ UMP consent ─▶ [iOS] ATT ─▶ preload)
               │
               ├─ user mới + onboarding_flow_enable ─▶ Choose Language ─▶ Native Full ─▶ Onboarding (3 page) ─(Done)─▶ Interstitial ─▶ Start ─(Play)─▶ Home
               └─ user cũ / onboarding_flow_enable=false ─▶ Home

App background -> foreground ─▶ App Open ad (cache 4h, không show đè fullscreen khác, không show trong luồng mở app)
```

Bảng ad từng màn, điều kiện đi tiếp và lý do policy: y hệt AdmobBase (xem README của bản Kotlin).
Màn trong luồng chuyển **tức thì** (`NoTransitionPage`) và bằng `context.go` (thay cả stack) nên trên
iOS cũng không vuốt-back về màn trước được.

### Khác biệt theo nền tảng (đã xử lý sẵn)
| | Android | iOS |
|---|---|---|
| Consent | UMP | UMP → **ATT** (chỉ hỏi khi `notDetermined` và đã được phép request ad) |
| Exit sheet + `AD_NATIVE_EXIT` | Back ở Home | Không có (iOS không có back, Apple cấm tự thoát app) |
| Back trong luồng | Onboarding: back về page trước; Native Full: back = đóng | Không có back |
| App Open | `AppStateEventNotifier` (ProcessLifecycleOwner) | `AppStateEventNotifier` (UIApplication) |
| AdMob App ID | `android/app/build.gradle.kts` | `ios/Flutter/{Debug,Release}.xcconfig` → `GADApplicationIdentifier` |
| Native layout | 24 file XML gốc (copy nguyên từ AdmobBase) | 24 layout UIKit dựng tay (`ios/Runner/NativeAd/`) |

## Key `onboarding_flow_enable` (cả Android lẫn iOS)
**1 key bool duy nhất, code 2 nền tảng giống hệt nhau** (`AdConfig.isOnboardingFlowEnabled`).
`false` = sau Splash vào thẳng Home (không đánh dấu đã qua luồng: bật lại thì user chưa qua vẫn thấy
luồng ở lần mở sau).

Muốn giá trị **khác nhau theo nền tảng** (VD tắt luồng + ad trên iOS lúc Apple review, Android vẫn bật):
1. Firebase console → Remote Config → *Add condition* → *Applies if… App* = app iOS (hoặc *Platform* = iOS).
2. Mở key `onboarding_flow_enable` → *Add new → Conditional value* → chọn condition iOS = `false`.
   Default value (Android) = `true`. Publish.

Splash **chờ lần fetch đầu tiên tối đa 3s** trước khi quyết định luồng, nên giá trị trên console có
hiệu lực ngay từ lần mở app ĐẦU TIÊN (máy reviewer cài mới) — bản Kotlin chỉ áp dụng từ lần mở sau.

Cùng cơ chế Condition cho mọi key khác: `ads_enabled`, và đặc biệt các key `AD_*` (ad unit Android
và iOS khác nhau → tạo conditional value cho iOS).

## Kiến trúc
```
lib/
├── main.dart                         # Prefs → Firebase → AdConfig.init → Remote Config → consent cache → App Open
├── app/                              # App (MultiBlocProvider + MaterialApp.router), router (go_router), theme
├── core/
│   ├── ads/
│   │   ├── ad_config.dart            # ⭐ mọi key Remote Config + default (placement AD_*, capping, timing)
│   │   ├── ad_placement.dart         # ⭐ danh sách placement AD_* + ad unit default Android / iOS
│   │   ├── ad_test_ids.dart          # ID test của Google theo nền tảng
│   │   ├── ads_master.dart           # công tắc tổng ads_enabled (Cubit)
│   │   ├── consent_manager.dart      # UMP + ATT + init MobileAds
│   │   ├── first_flow_ads.dart       # ⭐ preload native của luồng mở app
│   │   ├── full_screen_ad_gate.dart  # chống show đè + mốc khoảng cách
│   │   ├── fullscreen/               # interstitial (capping), app open, rewarded (test), onPaidEvent
│   │   ├── banner/                   # adaptive banner
│   │   └── native/
│   │       ├── native_layout.dart    # 24 tên layout (type_layout)
│   │       ├── native_ad_request.dart# request + pool preload theo (ad unit, layout)
│   │       ├── native_ad_sizer.dart  # đo chiều cao thật của layout từ native (channel)
│   │       ├── native_ad_template.dart / placement_native_ad.dart / native_ad_slot.dart
│   │       ├── ad_wait.dart          # chờ impression có timeout (Cubit)
│   │       └── ad_skeleton.dart      # shimmer giữ chỗ
│   ├── firebase/                     # bootstrap (no-op khi chưa cấu hình), remote config, analytics, FCM
│   ├── lifecycle/resumed_timer.dart  # timer chỉ đếm khi app foreground (= repeatOnLifecycle(RESUMED))
│   ├── locale/                       # 46 ngôn ngữ + LocaleCubit (đổi ngôn ngữ không dựng lại luồng)
│   └── links/, storage/, utils/
├── features/                         # splash, language, native_full, onboarding, start, home, settings (page + cubit)
└── l10n/                             # app_<locale>.arb (convert từ values-*/strings.xml của AdmobBase)

android/app/src/main/
├── kotlin/.../ads/AdmobNativeAdFactory.kt  # 1 factory cho cả 24 layout (customOptions["layout"])
├── kotlin/.../ads/NativeLayouts.kt         # tên -> R.layout
├── kotlin/.../ads/NativeAdSizerChannel.kt  # đo chiều cao layout
└── res/layout/layout_native_*.xml + res/values/ad_*.xml   # copy nguyên từ AdmobBase

ios/Runner/NativeAd/
├── AdmobNativeAdFactory.swift        # factory + NativeAdSizerChannel
├── NativeAdLayouts.swift             # router 24 layout + shared helpers
├── NativeAdSmallLayouts.swift        # nhóm layout Small
├── NativeAdMediumLayouts.swift       # nhóm layout Medium / Horizontal / Media-left
├── NativeAdFullLayouts.swift         # nhóm layout Full Screen
└── NativeAdViews.swift               # khối dựng chung (card, label, CTA gradient/outline, stack...)
```

**Native ad trong Flutter:** layout được chọn **lúc load** (factory native dựng view ngay khi ad về),
nên pool preload theo cặp (ad unit, layout). Platform view cần chiều cao cố định, còn layout là
wrap_content → `NativeAdSizer` hỏi native đo layout ở đúng bề rộng (Android inflate + measure,
iOS Auto Layout) để giữ chỗ + skeleton bằng đúng ad thật.

**Thêm 1 layout native mới:** thêm ở 3 nơi cùng tên — `NativeLayout` (Dart), `res/layout` +
`NativeLayouts.kt` (Android), `NativeAdLayouts.build` (iOS).

## Setup cho app mới (clone từ base)

### 1. Identity
- Android: `applicationId` / `namespace` trong `android/app/build.gradle.kts` (+ đổi package Kotlin).
- iOS: `PRODUCT_BUNDLE_IDENTIFIER` (Xcode → Runner → Signing & Capabilities), team ký.
- Tên app: `android:label` (AndroidManifest) / `CFBundleDisplayName` (Info.plist); icon.
- Khác bản Kotlin: không còn `applicationIdSuffix ".debug"` (để 1 cấu hình Firebase dùng chung cho
  cả debug/release trên 2 nền tảng).

### 2. Ad IDs thật (bắt buộc trước khi release)
- **AdMob App ID** — mỗi nền tảng 1 cái:
  - Android: `releaseAdmobAppId` trong `android/app/build.gradle.kts` (build release FAIL khi còn `REPLACE_ME`).
  - iOS: `ADMOB_APP_ID` trong `ios/Flutter/Release.xcconfig` (build Release/Profile FAIL khi còn `REPLACE_ME`,
    Run Script "Check AdMob App ID"). Debug dùng App ID test trong `Debug.xcconfig`.
- **Ad Unit IDs**: `ad_unit` của các key `AD_*` trên Remote Config (iOS qua conditional value) +
  default trong `lib/core/ads/ad_placement.dart` (`android:` / `ios:`).
- **iOS**: bổ sung `SKAdNetworkItems` trong Info.plist nếu dùng mediation.

### 3. Firebase
```
dart pub global activate flutterfire_cli
flutterfire configure     # chọn project, tick android + ios -> ghi đè lib/firebase_options.dart
```
Chưa cấu hình thì mọi wrapper Firebase no-op, app vẫn chạy (Remote Config dùng default trong code).
Android cũng nhận `android/app/google-services.json` (gradle plugin tự bật khi có file).

### 4. UMP consent + ATT
- AdMob → Privacy & messaging → tạo **GDPR message** cho cả app Android và iOS.
- iOS: nên tạo thêm **IDFA explainer message** (UMP hiện trước popup ATT). Sửa câu
  `NSUserTrackingUsageDescription` trong Info.plist (có thể localize bằng InfoPlist.strings).
- Test (khu test ở Home, chỉ debug): *Force EEA* → *Reset consent* → *Gather consent*.
  Emulator / simulator tự là test device; máy thật cần hashed device id (`ConsentDebugSettings.testIdentifiers`).

### 5. FCM push
- Android: sẵn sàng sau khi có Firebase.
- iOS: Xcode → Runner → *Signing & Capabilities* → thêm **Push Notifications** (+ Background Modes
  → Remote notifications nếu cần), upload **APNs key** lên Firebase console. Chỉ test trên máy thật.
- Khu test ở Home: *Request notification permission* → *Get FCM token* (copy clipboard + log).

## Remote Config keys
Mọi key dùng **chung tên cho Android và iOS**. Default trong code: `AD_*` ở `ad_placement.dart`,
còn lại ở `ad_config.dart`.

**Placement `AD_*`** — JSON:
```json
{"enable":true,"type_layout":"layout_native_ad_medium_horizontal","ad_unit":["","ca-app-pub-xxx/yyy"]}
```
- `enable`: `false` = tắt placement (màn chờ ad thì đi tiếp luôn, Native Full thì bỏ hẳn màn).
- `ad_unit`: id **khác rỗng đầu tiên**; không có id → không có ad (release). Debug/profile luôn ID test.
- `type_layout`: 1 trong 24 tên ở `native_layout.dart`; thiếu / tên lạ → layout mặc định của placement.
  Layout `*full*` chỉ dùng cho `AD_NATIVE_FULL_LANGUAGE`.
- JSON hỏng → default trong code.

| Key | Vị trí |
|---|---|
| `AD_NATIVE_SPLASH` | Native ở Splash |
| `AD_NATIVE_LANGUAGE_LOADING` / `_1` / `_2` / `_APPLYING` / `_APPLIED` | 5 phase của Choose Language |
| `AD_NATIVE_FULL_LANGUAGE` | Native Full sau Choose Language |
| `AD_NATIVE_ONBOARDING` | Native ở Onboarding (mỗi page 1 ad) |
| `AD_INTER_ONBOARDING` | Interstitial khi xong Onboarding |
| `AD_NATIVE_GET_STARTED` | Native ở Start |
| `AD_NATIVE_EXIT` | Native trong Exit sheet (chỉ Android) |
| `AD_APP_OPEN` | App Open |

**Key khác:**

| Key | Default | Ý nghĩa |
|---|---|---|
| `ads_enabled` | `true` | Công tắc tổng: `false` = không UMP / ATT, không init SDK, không ad nào. Đè mọi `AD_*` |
| `onboarding_flow_enable` | `true` | `false` = sau Splash vào thẳng Home (xem mục riêng ở trên) |
| `app_open_min_gap_sec` | `10` | Khoảng cách sau fullscreen ad khác |
| `interstitial_min_interval_sec` | `60` | Khoảng cách tối thiểu giữa 2 fullscreen |
| `interstitial_max_per_session` | `5` | Trần interstitial mỗi session |
| `language_loading_enabled` | `true` | Có phase Loading ở đầu Choose Language |
| `language_loading_time_ms` | `2000` | Thời gian tối thiểu của phase Loading |
| `native_full_close_delay_ms` | `0` | Native Full: bao lâu mới hiện nút đóng (trần 5000) |
| `native_full_auto_skip_ms` | `3000` | Native Full: tự đi tiếp sau impression; `<= 0` = chờ user đóng |

## Hành vi fallback (không kẹt user)
Giống AdmobBase: consent lỗi → app vẫn chạy; native Splash fail / quá 10s → vẫn đi; interstitial chưa
load / bị cap → `onDismiss` gọi ngay; màn chờ impression tối đa 4s (chỉ đếm khi app foreground);
Native Full fail → sang Onboarding; Remote Config không fetch được trong 3s → dùng giá trị đã lưu / default.

## Chạy & build (tách môi trường `dev` / `prod`)
Môi trường được chọn qua `--dart-define=APP_ENV=dev|prod` (`lib/core/config/app_env.dart`):
- **`dev`**: luôn dùng Google Test Ad IDs (kể cả khi build `--release` cho QA; Android `build.gradle.kts` và iOS `ios/Scripts/configure_admob_app_id.sh` tự gán Test AdMob App ID và bỏ qua check `REPLACE_ME`).
- **`prod`**: dùng Ad Unit ID & AdMob App ID thật khi build `--release`. Build `debug`/`profile` vẫn tự động ép ID test để tránh invalid traffic theo chính sách AdMob.
- Nếu không truyền `APP_ENV`: `debug`/`profile` mặc định là `dev`, `release` mặc định là `prod`.

```bash
flutter pub get
flutter gen-l10n                                                   # sinh code l10n vào lib/l10n/gen/ (l10n.yaml)

# Môi trường DEV (luôn dùng ID test — chạy được ngay cả khi chưa điền AdMob App ID thật)
flutter run --dart-define=APP_ENV=dev
flutter build apk --release --dart-define=APP_ENV=dev              # bản QA release Android
flutter build ios --release --no-codesign --dart-define=APP_ENV=dev # bản QA release iOS (không ký)
flutter build ipa --release --dart-define=APP_ENV=dev              # bản QA IPA iOS (cần signing)

# Môi trường PROD (ID thật — yêu cầu điền AdMob App ID thật cho Android & iOS)
flutter build appbundle --release --dart-define=APP_ENV=prod       # release Android
flutter build ipa --release --dart-define=APP_ENV=prod             # release iOS (+ signing)
```
⚠️ **Không đặt project trên ổ ExFAT/FAT** (như `/Volumes/Akaza`): macOS sinh file `._*` cạnh mọi
file, làm `flutter gen-l10n` crash và Gradle fail (`._drawable-v21 is not a directory`). Chuyển
project sang ổ APFS, hoặc chạy `find . -name '._*' -delete` trước mỗi lần build.

## TODO trước khi release
- [ ] AdMob App ID thật cho **Android** (`build.gradle.kts`) và **iOS** (`Release.xcconfig`)
- [ ] `ad_unit` thật cho mọi `AD_*`: Android (default code + console), iOS (default code `ios:` + conditional value)
- [ ] `flutterfire configure`; tạo GDPR message (+ IDFA explainer) trên AdMob cho cả 2 app
- [ ] Link Terms/Privacy, email, `appStoreId` trong `lib/core/links/app_links.dart`
- [ ] Icon, tên app, bundle id / applicationId, signing Android, team iOS
- [ ] iOS: Push capability + APNs key (nếu dùng FCM); SKAdNetwork của các mediation network
- [ ] Xóa khu test ad ở Home
