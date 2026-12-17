# Genofax® Flutter Application
## Technical Audit, Modernization & Android UI Repair Report

| | |
|---|---|
| **Application** | Genofax® — Gut Status™ consumer microbiome testing app |
| **Repository** | `genofax_flutter` |
| **Package / Bundle ID** | `com.genofax.ios.app` (Android + iOS) |
| **Version audited** | `1.2.6+36` |
| **Branch** | `chore/modernization-audit` (baseline `22da444`) |
| **Report date** | 18 December 2026 |
| **Prepared by** | Senior Flutter Engineer / Mobile Architect / Android–iOS Compatibility Specialist / QA Engineer |
| **Toolchain** | Flutter 3.50.1 · Dart 3.14.0 · Xcode 27.3 · CocoaPods 1.17.0 · AGP 9.3.1 · Gradle 9.5.0 · Kotlin 2.4.20 · JDK 25 (Android Studio JBR) |
| **Scope** | Full project audit, Android UI repair, dependency and platform modernization, feature & API verification, remediation, regression testing |

---

## 1. Executive Summary

### 1.1 What was found

The application is an approximately two-year-old Flutter codebase (114 Dart files, ~20,000 lines as found) that
has been maintained against iOS only. The audit confirmed the reported symptom — *"iOS works, Android
is broken"* — and identified its root cause, which is more fundamental than a layout problem:

> **The Android target could not be built at all.** `android/settings.gradle` and
> `android/app/build.gradle` used the imperative `apply from: …/flutter.gradle` mechanism that
> Flutter removed in 3.50. Those SDK scripts are now stubs whose entire body throws a
> `GradleException`. Every build-dependency version was also below Flutter 3.50.1's hard-error floor,
> and the module declared no AGP `namespace`.

Because no Android binary could be produced, Android had effectively been unverifiable for the entire
period in which the UI defects accumulated. Behind that blocker sat a second class of problem that is
not Android-specific but surfaces far more often there: **there was no error handling anywhere in the
data layer.** The codebase contained zero `try`/`catch` and zero request timeouts across all five
repositories and six of seven controllers, and 17 of 18 JSON models were parsed without first checking
the HTTP status code. A single failed request therefore became an unhandled async exception that left
the UI on a permanent spinner.

### 1.2 Severity profile

A 12-stream parallel discovery pass over the whole project produced **338 catalogued findings**:

| Severity | Count | Definition |
|---|---:|---|
| **Critical** | 13 | Build blockers, crashes, data-integrity or launch-blocking defects |
| **High** | 81 | Broken features, security exposure, systematic Android layout failures |
| **Medium** | 119 | Degraded behaviour, maintainability risk, inconsistent platform treatment |
| **Low** | 100 | Cosmetic, dead code, duplication, minor deprecations |
| **Informational** | 25 | Context and observations requiring no action |

### 1.3 What was fixed

| Area | Outcome |
|---|---|
| Android Gradle toolchain | **Fixed** — migrated to the declarative Kotlin DSL; the Android target builds again |
| Dependency modernization | **Fixed** — 69 packages upgraded, 3 abandoned packages replaced, 3 unused removed, 2 security advisories cleared |
| Global error handling & crash reporting | **Fixed** — `runZonedGuarded` + `FlutterError.onError` + `PlatformDispatcher.onError`; Crashlytics wired for the first time |
| Data layer robustness | **Fixed** — shared `ApiClient` with 30 s timeouts, typed `ApiException`, status gate before every parse; 23 call sites given error handling |
| Splash deadlock | **Fixed** — the version gate now fails open instead of stranding the user |
| Android UI hazards | **Fixed** — orientation lock, `SafeArea`, keyboard-safe auth screens, OTP overflow, two `Row` overflow classes, back-button handling, text-scale clamping, system bar styling |
| App Lock security | **Fixed** — lifecycle re-lock, authenticated disable, passcode fallback, no dead-end lockout |
| Push notifications | **Fixed** — rotated FCM tokens are now persisted, iOS waits for APNS, duplicate-page stacking removed |
| Confirmed functional bugs | **Fixed** — wrong-kit dialog, discarded kit selection, barcode scanner single-use, three unguarded list indexes |
| State-mutation-during-build fault | **Fixed** — exposed by the new error handling; 17 screens start a fetch from `initState` and mutated observables mid-build. Fixed centrally in `ApiStateMixin` (§13.3) |
| Design modernization | **Done** — radius scale, heading leading, WCAG-compliant error colour, input focus rings, themed snackbars/cards/dialogs, 48 dp targets. Brand palette untouched (§14) |
| Code quality | **Done** — all unused imports, dead declarations and `print` calls removed; `withOpacity` migrated; 501 constructors made `const`; three duplicated blocks collapsed. 169 → 132 analyzer issues, 0 errors |
| Release signing | **Documented, not fixed** — no keystore exists in the repository; this requires the client's signing material |
| Token at rest | **Partially fixed** — excluded from Android backup and device transfer; migration to encrypted storage is a recommended follow-up |

### 1.4 Release readiness

| Target | Status |
|---|---|
| **Android debug build** | ✅ Builds (`flutter build apk --debug`) |
| **Android release build** | ⚠️ Builds, but **cannot be shipped** — signed with the debug keystore; no release keystore exists in the repository |
| **iOS debug build** | ✅ Builds |
| **iOS release build** | ✅ Builds unsigned (31.3 MB); a shippable archive additionally requires the client's distribution certificate |
| **Static analysis** | ✅ 0 errors |
| **Automated tests** | ❌ None — the only test file is the unmodified Flutter counter template |

**The app is not release-ready**, and both blockers need client material rather than code: Android
release signing (no keystore exists in the repository) and, for iOS, a privacy manifest plus an ATT
story. Everything else listed under *Outstanding Issues* is a quality or hardening concern rather
than a ship blocker.

---

## 2. Project Overview

### 2.1 Purpose

Genofax® is a direct-to-consumer gut microbiome testing product. The app lets a user register a test
kit (by barcode or code entry), complete a sampling questionnaire, and then read back a personalised
microbiome report: health and functional scores, phylum/genus composition, bacterial function
analysis, and food/supplement recommendations. A Shopify-backed storefront sells additional kits.

### 2.2 Architecture

```
lib/
├── main.dart                 bootstrap, error handling, app lock gate, theming
├── views/      (36 screens)  feature-grouped UI
├── widgets/    (30)          shared presentation components
├── controller/ (8)           GetxController state holders + ApiStateMixin
├── repository/ (6)           HTTP data access + ApiClient
├── model/      (18)          hand-written JSON models (93 classes)
├── service/    (1)           Firebase Messaging / local notifications
├── theme/                    colour tokens, text theme, dimensions
└── utils/                    constants, globals, extensions, error reporter
```

| Property | Value |
|---|---|
| State management | GetX (`get` 4.7.3) — `.obs` / `Obx` / `GetX<T>` |
| Dependency injection | Ad-hoc `Get.put()` in `State` field initializers (31 sites, 8 controllers) |
| Navigation | Imperative only — mixes `Get.to`/`Get.offAll` (49 sites) with `Navigator.push`/`pop` (9 sites). No named routes, no `getPages`, no deep links |
| Networking | `package:http` behind five repository classes and one shared `ApiClient` |
| Serialization | Hand-written `fromJson` factories. No `json_serializable`, no `freezed` |
| Persistence | `shared_preferences` only — three keys: `auth_token`, `theme_mode`, `biometric_auth` |
| Backends | `https://app.genofax.com/api` (main) and `https://genofax.com/api` (Shopify shop) |
| Largest files | `questionnaire_page.dart` (2,014 lines), `edit_profile_page.dart` (~790), `registration_page.dart` (~750) |

### 2.3 Structural observations

- **No route table.** Navigation targets are constructed inline. This blocks deep links, push-to-screen
  routing, and navigator-level analytics, and it is why the notification handler could only ever open
  the dashboard.
- **No base classes or bindings.** Each controller, repository, and page repeats its own setup. The
  `Authorization` header was hand-built inline in 27 separate places before this audit.
- **Mutable `StatefulWidget` fields.** Twelve widgets declare non-final instance fields, which the
  analyzer flags as `must_be_immutable`. Two of these were live bugs (see §10).
- **Global mutable state.** `Variables` is a class of mutable statics (`authToken`, `hasReport`,
  `hasKit`, `userLocale`, `sharedPreferences`) read directly from views. This is the mechanism behind
  the launch-ordering races fixed in §13.

---

## 3. Screen-by-Screen UI Audit

All 36 screens were audited from source against Android layout constraints. The reference device
width is **360 dp**, the most common Android logical width (Galaxy A series, most Xiaomi/Oppo/Realme);
the narrowest shipping iPhone is 375 dp, which is why several of these defects are Android-only.

### 3.1 Android-only layout defects — found and fixed

| Screen | Defect | Severity | Status |
|---|---|---|---|
| `phone_verification_page` | OTP row needs exactly 6 × 48 = 288 px; a 360 dp phone offers 282 px, so the sixth box is cut by an overflow stripe. Worse at Android's "Large" display size (≈46 px overflow) | Critical | **Fixed** — `fieldWidth` now derived from `LayoutBuilder` constraints and clamped to 32–48 px |
| `login_page` | Non-scrollable `Column` (~500 dp of fixed children) containing text fields; Gboard removes 300–340 dp of a 360×800 viewport, so the body overflows when the keyboard opens | Critical | **Fixed** — `SafeArea` + `SingleChildScrollView` + `ConstrainedBox`/`IntrinsicHeight` so the existing `Spacer()`s still work |
| `password_reset_page` | Same structure, single trailing `Spacer()`, even less slack | Critical | **Fixed** — same treatment |
| All 36 screens | Android was not orientation-locked while iOS was (`Info.plist` is portrait-only). In landscape the viewport drops to ~360 dp and every `size.height * 0.x` box becomes meaningless | Critical | **Fixed** — `android:screenOrientation="portrait"` on the activity |
| `menu_page` | Contact card puts a bare `Column` inside a `Row` with no `Expanded`, so its text is measured at full single-line intrinsic width and never wraps. The correct version of the same card exists next door in `contact_us_card.dart` | High | **Fixed** — wrapped in `Expanded` |
| `registration_page`, `edit_profile_page` | Country-picker rows use `Row` + `Spacer` with two unconstrained `Text`s inside a `0.7 × screenWidth` dialog — 134 px available at 360 dp versus 155 px at 390 dp. "United States (US)" + "+1" does not fit | High | **Fixed** (both copies) — name `Text` wrapped in `Expanded` with `TextOverflow.ellipsis`, `Spacer` removed |
| `main_page` | No `PopScope` anywhere in the app. The selected tab lives in a GetX controller, not the Navigator, and `MainPage` is the only route after login — so Android's back gesture terminated the app from any tab | High | **Fixed** — back returns to Home from a non-home tab, then asks before exiting |
| `onboarding_page`, `biometric_failure_page`, `answer_submitted_page`, `main_page`, 3 × `extendBodyBehindAppBar` auth screens | Zero `SafeArea` and zero `MediaQuery.padding` reads in the entire app. `targetSdk 34` masked this; `targetSdk 36` forces edge-to-edge and would have broken all of them at once | High | **Fixed** — `SafeArea` added to every `AppBar`-less and inset-exposed body |
| `login_page`, `registration_page`, `password_reset_page` | `AppBar(backgroundColor: Colors.transparent)`: `computeLuminance()` ignores alpha, returns 0, and Flutter infers `Brightness.dark` → **white status bar icons on the #F6FBFB light scaffold**. iOS does not show it because `UIViewControllerBasedStatusBarAppearance=false` routes through a path iOS 13+ ignores | High | **Fixed** — `appBarTheme.systemOverlayStyle` declared explicitly per theme |
| Every screen | The Android system navigation bar was never styled; Flutter's `AppBar` deliberately emits no nav-bar fields, and `@android:style/Theme.Light.NoTitleBar` supplies no `windowLightNavigationBar` | High | **Fixed** — `AnnotatedRegion<SystemUiOverlayStyle>` installed in `MaterialApp.builder` for every route |
| `input_field`, `input_field_with_icon` | `Container(height: 45)` is *exactly* the decorator's intrinsic height at text scale 1.0 (24 px padding + 21 px line box). Any OS font scale clips the caret. Android exposes font size **and** display size as two independent sliders | High | **Fixed** — `BoxConstraints(minHeight: 45)`, plus app-wide text scaling clamped to 1.0–1.3 |
| Theme | `fontFamily: 'Roboto'` was declared but never bundled: real Roboto on Android, silent San Francisco fallback on iOS. Different per-glyph advance widths are the root mechanism behind the whole "off by a few pixels on one platform only" defect class | High | **Fixed** — explicit family removed so each platform uses its own metrics consistently |
| Android launcher | `android:label` was the raw project name `genofax_flutter` while iOS showed "Genofax®" | Medium | **Fixed** |

### 3.2 Android layout hazards catalogued but not repaired

These are real and documented, but each needs visual design sign-off rather than a mechanical fix:

| Screen | Hazard | Severity |
|---|---|---|
| `microbiome_page` | `TreeDiagram` lays out with absolute `Positioned` coordinates inside a `Stack` clipped to a fixed 195 px | Medium |
| `home_page` | Dashboard gauge needle points at the wrong value when the card title wraps or the font scales | Medium |
| `my_kits_page` | Tab content past the third kit is clipped and unreachable (`height: size.height * 0.3`) | Medium |
| 4 progress-bar widgets | Thumb positioned from *screen* width minus a magic constant instead of from the parent's constraints | Medium |
| All screens | iOS scroll physics and iOS back chevrons (`Icons.arrow_back_ios`) are applied unconditionally on Android | Medium |
| `add_kit_page` | Camera preview uses `BoxFit.cover` with no scan window, so the Android preview is heavily cropped | Medium |
| Launch | The Android launch theme tracks system dark mode while the app tracks a stored preference, causing a black-to-white flash | Medium |
| `edit_profile_page` | Delete-account dialog mixes a text field with a non-scrollable `AlertDialog` content | Medium |
| `questionnaire_page` | Height (feet/inch) question is a `Row` of four non-flex children | Low |
| `microbiome_page` | Radial chart legend can overflow for long phylum names | Low |
| Several | Network image placeholders are unsized, so rows jump height while images load | Low |

> **Note on orientation locking.** `android:screenOrientation="portrait"` is honoured on phones, but
> **Android 16 (API 36) ignores orientation restrictions on displays ≥ 600 dp**. On tablets and
> unfolded foldables these screens *will* render in landscape. The scrollability work in §3.1 is
> therefore load-bearing, not belt-and-braces.

---

## 4. Dependency Audit

Dependencies are classified using the six categories required by the audit brief.

### 4.1 Classification

| Category | Packages |
|---|---|
| **Current and healthy** | `firebase_core` 3.15.2, `firebase_analytics` 11.6.0, `firebase_crashlytics` 4.3.10, `firebase_messaging` 15.2.10, `mobile_scanner` 7.5.1, `local_auth` 2.3.0, `intl` 0.20.3, `http` 1.7.0, `shared_preferences` 2.5.6, `url_launcher` 6.3.3, `cached_network_image` 3.4.1, `get` 4.7.3 |
| **Outdated but safe** | `shimmer` 2.0.0 (4.0.0 available), `percent_indicator` 4.2.5, `carousel_slider` 5.1.2, `flutter_local_notifications` 17.2.4 (19.x available), `cupertino_icons` 1.0.9 |
| **Deprecated / abandoned — replaced** | `package_info` → `package_info_plus` 10.2.2; `flutter_native_timezone` → `flutter_timezone` 5.1.1; `webview_flutter` 3.0.4 → 4.14.1 (API rewrite) |
| **Breaking-change upgrades performed** | `share_plus` 7.0.2 → 13.3.1 (`Share.share` → `SharePlus.instance.share(ShareParams(...))`); `webview_flutter` 3.x → 4.x (`WebView` widget → `WebViewController` + `WebViewWidget`) |
| **Unused — removed** | `google_fonts` 4.0.5, `win32` 5.5.4, `path_provider` 2.0.15 (all zero imports in `lib/`), plus the declared-but-unreferenced `Wulkan` font asset |
| **Security-relevant** | `archive` 3.3.7 was subject to two advisories (GHSA-9v85-q87q-g4vg, GHSA-r285-q736-9v95) as a transitive dependency of `flutter_launcher_icons` → `image`. Resolved by upgrade to 3.6.1 |

### 4.2 Why the Android build broke on `shared_preferences`

The lockfile was roughly two years stale. `shared_preferences_android` 2.1.4 still referenced
`io.flutter.plugin.common.PluginRegistry.Registrar` — the **v1 embedding**, which the current Flutter
engine has removed. The Java compile failed with `cannot find symbol: class Registrar`. A
`flutter pub upgrade` within the existing constraints moved it to 2.5.5 and resolved it.

All 16 Android-side plugins were then re-verified programmatically for both failure modes:

- **AGP 9 `namespace` declared:** 16 / 16 ✅
- **No v1-embedding (`PluginRegistry.Registrar`) references:** 16 / 16 ✅

### 4.3 One deliberate pin

```yaml
flutter_html: ^3.0.0-beta.2
# Pinned: flutter_html 3.0.0 calls html's top-level matches(), which
# 0.15.7 moved into a class. Any newer html breaks the Dart compile.
html: 0.15.6
```

`flutter_html` is used in **15 files** to render server-delivered HTML (blog bodies, product
descriptions, legal copy), so it is load-bearing. Version 3.0.0 is the latest release and the package
is effectively unmaintained. The pin is the correct short-term action; see §16 for the longer-term
recommendation.

### 4.4 Full version delta

| Package | Scope | Before | After | Change |
|---|---|---|---|---|
| `cached_network_image` | direct main | 3.3.1 | 3.4.1 | upgraded |
| `carousel_slider` | direct main | 5.0.0 | 5.1.2 | upgraded |
| `cupertino_icons` | direct main | 1.0.5 | 1.0.9 | upgraded |
| `firebase_analytics` | direct main | 11.6.0 | 11.6.0 | unchanged |
| `firebase_core` | direct main | 3.15.2 | 3.15.2 | unchanged |
| `firebase_crashlytics` | direct main | 4.3.10 | 4.3.10 | unchanged |
| `firebase_messaging` | direct main | 15.2.10 | 15.2.10 | unchanged |
| `flutter` | direct main | 0.0.0 | 0.0.0 | unchanged |
| `flutter_html` | direct main | 3.0.0-beta.2 | 3.0.0 | upgraded |
| `flutter_launcher_icons` | direct dev | 0.11.0 | 0.11.0 | unchanged |
| `flutter_lints` | direct dev | 2.0.1 | 2.0.3 | upgraded |
| `flutter_local_notifications` | direct main | 17.2.2 | 17.2.4 | upgraded |
| `flutter_native_timezone` | direct main | 2.0.0 | — | **removed** |
| `flutter_otp_text_field` | direct main | 1.1.1 | 1.5.1+1 | upgraded |
| `flutter_test` | direct dev | 0.0.0 | 0.0.0 | unchanged |
| `flutter_timezone` | direct main | — | 5.1.1 | **added** |
| `get` | direct main | 4.6.6 | 4.7.3 | upgraded |
| `google_fonts` | direct main | 4.0.5 | — | **removed** |
| `html` | direct main | 0.15.4 | 0.15.6 | upgraded |
| `http` | direct main | 1.2.2 | 1.7.0 | upgraded |
| `internet_connection_checker` | direct main | 1.0.0+1 | 1.0.0+1 | unchanged |
| `intl` | direct main | 0.20.3 | 0.20.3 | unchanged |
| `local_auth` | direct main | 2.3.0 | 2.3.0 | unchanged |
| `mobile_scanner` | direct main | 7.5.1 | 7.5.1 | unchanged |
| `package_info` | direct main | 2.0.2 | — | **removed** |
| `package_info_plus` | direct main | — | 10.2.2 | **added** |
| `percent_indicator` | direct main | 4.2.3 | 4.2.5 | upgraded |
| `share_plus` | direct main | 7.0.2 | 13.3.1 | upgraded |
| `shared_preferences` | direct main | 2.1.0 | 2.5.6 | upgraded |
| `shimmer` | direct main | 2.0.0 | 2.0.0 | unchanged |
| `url_launcher` | direct main | 6.3.0 | 6.3.3 | upgraded |
| `webview_flutter` | direct main | 3.0.4 | 4.14.1 | upgraded |


`path_provider` and `win32` were removed as direct dependencies and now appear only transitively
(pulled in by `cached_network_image` and `package_info_plus` respectively).

In total **69 packages** changed version; the complete transitive delta is reproducible with
`git diff pubspec.lock`.

---

## 5. Android Compatibility Audit

### 5.1 Before and after

| Setting | Before | After | Flutter 3.50.1 floor |
|---|---|---|---|
| Build script language | Groovy (`.gradle`) | **Kotlin DSL (`.gradle.kts`)** | — |
| Plugin application | Imperative `apply from:` | **Declarative `plugins { }`** | declarative required |
| Android Gradle Plugin | 7.1.2 | **9.3.1** | 9.1.1 (hard error below) |
| Gradle | 7.4 | **9.5.0** | 9.3.1 (hard error below) |
| Kotlin Gradle Plugin | 1.9.0 | **2.4.20** | 2.4.10 (hard error below) |
| Java / JVM target | 8 | **17** | 17 (hard error below) |
| `compileSdk` | 34 | **`flutter.compileSdkVersion`** (36) | — |
| `targetSdk` | 34 | **`flutter.targetSdkVersion`** (36) | Play requires ≥ 35 |
| `minSdk` | 23 | **24** (forced by dependencies) | Flutter default is 24 |
| `namespace` | *absent* | **`com.genofax.ios.app`** | required by AGP 8+ |
| `package=` in manifests | present | **removed** | forbidden by AGP 8+ |
| `google-services` plugin | `classpath` (legacy) | **`id("com.google.gms.google-services") version "4.6.0"`** | — |
| `android.enableJetifier` | `true` | **removed** (obsolete) | — |
| Gradle JVM heap | `-Xmx1536M` | **`-Xmx8G`, metaspace 4G** | — |

**The effective `minSdk` rose from 23 to 24, and this could not be avoided.** The intent was to keep
23 so the supported-device range was not silently narrowed, but after the dependency upgrade six
transitive plugin implementations declare `minSdk 24` — `shared_preferences_android`,
`path_provider_android`, `local_auth_android`, `url_launcher_android`, `webview_flutter_android` and
`flutter_plugin_android_lifecycle`. The manifest merger takes the maximum, so the built APK is
`minSdk 24` whatever the app module declares.

This was caught by inspecting the **built artifact**, not the source: an earlier draft of
`app/build.gradle.kts` carried a comment claiming 23 was retained while the merged manifest said 24.
The module now declares 24 so that source and artifact agree.

**Consequence for the client: Android 6.0 (API 23) devices can no longer install the app.** Holding
23 would mean pinning those six plugins to older major versions, which would forfeit most of the
security and compatibility gains of this engagement. The recommendation is to accept 24 and check
the Play Console's device-reach figure before release.

### 5.2 Manifest changes

| Change | Reason |
|---|---|
| `package=` attribute removed | Forbidden by AGP 8+; replaced by `namespace` in `build.gradle.kts` |
| `android:usesCleartextTraffic="true"` **removed** | Verified zero `http://` URLs anywhere in `lib/`. Both API hosts are HTTPS. The flag was pure attack surface |
| `android:label` → `Genofax®` | Matched iOS; previously showed the raw project name |
| `android:screenOrientation="portrait"` added | Matched the iOS `Info.plist` portrait lock |
| `POST_NOTIFICATIONS` permission added | Required from Android 13; previously arrived only via plugin manifest merge |
| `android:taskAffinity=""` added | Current Flutter template default; prevents task-hijacking behaviour |
| `PROCESS_TEXT` `<queries>` intent added | Required by the Flutter engine's `ProcessTextPlugin` |
| `android:fullBackupContent` + `android:dataExtractionRules` added | **Security** — excludes the session token from Auto Backup and device-to-device transfer (see §11) |

### 5.3 Android items that remain open

| Item | Severity | Why it is not fixed here |
|---|---|---|
| Release builds are signed with the **debug keystore** | **Critical** | No keystore and no `key.properties` exist in the repository. Google Play will reject the artifact. Requires the client's signing material — see §16.1 |
| `google-services.json` OAuth client with a certificate hash is still bound to the abandoned `com.genofax.app` | High | The file contains two registered packages (`com.genofax.app`, `com.genofax.ios.app`). Correcting it requires Firebase console access and the release signing SHA-1, which depends on the keystore above |
| `openAppInAppStore` opens `market://details?id=com.genofax.app` while `applicationId` is `com.genofax.ios.app` | High | Which of the two IDs is the live Play Store listing cannot be determined from the repository. **Changing it blindly risks breaking a working update link.** Needs client confirmation |
| No `res/raw/jetsons_doorbell` for the custom notification sound the code requests | Medium | The asset is not in the repository; Android silently falls back to the default sound |
| No adaptive launcher icon, no Android 12 `SplashScreen` theme | Medium | Design asset work |
| R8 is explicitly **disabled** for release | Medium | AGP 9 flips `isMinifyEnabled`/`isShrinkResources` on by default where AGP 7 left them off. R8 then strips Firebase's reflectively-loaded `ComponentRegistrar` classes and Firebase never initialises. Both flags are now set explicitly to `false`; re-enabling R8 needs a validated keep-rule set and a full regression pass — see §15.2 |
| `MainActivity.kt` lives at `com/genofax/genofax_flutter/` but declares `package com.genofax.ios.app` | Low | Cosmetic directory/package mismatch; compiles correctly |

---

## 6. iOS Compatibility Audit

iOS was already functional and the primary objective was **not to regress it**. The native
configuration was audited and verified rather than modified.

| Property | Value | Assessment |
|---|---|---|
| Bundle identifier | `com.genofax.ios.app` | ✅ Matches `GoogleService-Info.plist` |
| Display name | `Genofax®` | ✅ |
| Deployment target | 15.0 (all configs + Podfile) | ✅ Correct for Xcode 27.3 |
| Swift version | 5.0 | ✅ |
| Device family | `1,2` (iPhone + iPad) | ⚠️ iPad is shipped but `Share` omits `sharePositionOrigin` |
| Orientation | Portrait only, `UIRequiresFullScreen` | ✅ Now matched on Android |
| App Transport Security | No `NSAppTransportSecurity` key — full defaults | ✅ Correct; all traffic is HTTPS |
| Usage descriptions | `NSCameraUsageDescription`, `NSFaceIDUsageDescription` | ✅ Both present and required |
| Background modes | `fetch`, `remote-notification` | ⚠️ `fetch` is declared with no implementation |
| Entitlements | `aps-environment = development` | ⚠️ Must be `production` for App Store builds |
| Crashlytics | `upload-symbols` build phase present | ✅ (Android had no equivalent — see §16) |

### 6.1 iOS items that remain open

| Item | Severity | Notes |
|---|---|---|
| No `PrivacyInfo.xcprivacy` in the app or in 7 pinned plugin pods | High | Apple requires privacy manifests for App Store submission. Several plugins need upgrading before this can be satisfied |
| `AdSupport`-backed `GoogleAppMeasurementIdentitySupport` and `GoogleAdsOnDeviceConversion` are linked with **no** `NSUserTrackingUsageDescription` and no ATT request | High | Risk of App Store review rejection |
| `criticalAlert` and `carPlay` notification options requested without the matching entitlements | Medium | The request silently degrades; it should be removed unless the entitlements are obtained |
| `MARKETING_VERSION` / `CURRENT_PROJECT_VERSION` (1.2.51 / 27) are dead settings that diverge from the effective `CFBundleShortVersionString` / `CFBundleVersion` (1.2.6 / 36) | Low | Confusing but harmless |
| `aps-environment` is `development` | Medium | Must be switched for release; typically handled by the distribution profile |
| **No `UIApplicationSceneManifest` in `Info.plist`.** The build emits: *"UIScene lifecycle support will soon be required."* | Medium | Surfaced by the iOS build run during this audit. The app will stop launching on a future iOS release until it is migrated |
| **Swift Package Manager is disabled**, and `flutter_local_notifications` does not support it | Medium | Surfaced by the same build. Flutter will make this a hard error in a future release |

> **Earlier in this engagement** (committed as `22da444`, before this audit) the iOS build was itself
> repaired: a `Podfile` `post_install` hook was forcing `IPHONEOS_DEPLOYMENT_TARGET = 13.0` across 55
> pod targets under an Xcode that requires 15.0+; `mobile_scanner` 2.1.0 pinned a GoogleMLKit build
> with no arm64-simulator slice; stale `EXCLUDED_ARCHS` entries remained in `Generated.xcconfig`; and
> `GoogleService-Info.plist` was referenced from `../../../Downloads/` rather than the in-repo copy.

---

## 7. Complete Feature Audit

### 7.1 Status definitions

| Status | Meaning |
|---|---|
| **Working** | Implemented, wired to a live endpoint, and verified to function |
| **Partially Working** | Functions in the main path but fails on a reachable edge case |
| **Broken** | Present in the UI but does not do what it claims |
| **Not Implemented** | Referenced but has no implementation |
| **Not Verified** | Implemented and plausible, but could not be exercised without authenticated credentials or a test account |
| **Deprecated** | Superseded or left in place unused |
| **Mocked** | Returns fabricated data instead of calling the backend |

> **Verification boundary.** A shared QA account was supplied late in the engagement, so the
> authenticated **read** surface was exercised against the live production backend. Nothing was
> created, modified, deleted, or purchased. The account holds **no registered kit and no report**, so
> every populated-report path remains *Not Verified*: the endpoints were confirmed to respond, and
> the app's empty-state handling was confirmed, but the rendering of real report data was not.
> No endpoint is reported as working on the strength of its implementation alone.

### 7.2 Feature matrix

| # | Feature | Screen(s) | Status | Notes |
|---|---|---|---|---|
| 1 | Splash / cold start | `splash_screen` | **Working** (was Broken) | Was able to deadlock permanently — see §13 |
| 2 | Forced-update gate | `splash_screen` → store | **Partially Working** | Endpoint verified live. Android was querying the **iOS** version record; now fixed. The store deep link may use the wrong package id (§5.3) |
| 3 | Connectivity check | `splash_screen` | **Working** | `internet_connection_checker`; now wrapped in `try`/`catch` |
| 4 | Locale/market detection | `country_detector` | **Working** (was Partially Working) | Derived from device timezone. Threw `RangeError` on single-segment identifiers such as `UTC`; now guarded and awaited before use |
| 5 | Onboarding carousel | `onboarding_page` | **Partially Working** | Reduced to a single slide with the page indicator force-hidden — the carousel is effectively vestigial |
| 6 | Registration | `registration_page` | **Broken (backend)** | Confirmed by the client: `POST /register` depends on an SMTP server that is **currently down**, so new users cannot complete sign-up. This is a backend/infrastructure fault, not an app defect. Client-side validation reviewed; country-picker overflow fixed |
| 7 | Login | `login_page` | **Working** | ✅ **Verified live** — `POST /login` returns HTTP 200 with a bearer token in 0.16 s. Fixed: keyboard overflow, `access_token!` force-unwrap, missing error handling, unsafe `AuthResponse` parsing |
| 8 | "Remember me" | `login_page` | **Working** | Defaults to **on**; persists the token to `SharedPreferences` |
| 9 | Password reset request | `password_reset_page` | **Broken (backend)** | Delivers via the same SMTP server that is currently down. The request itself was **not sent** — it would email a real user. Fixed client-side: keyboard overflow, error handling. Error strings are prefixed with the literal `"message"` (§9.4) |
| 10 | Session restore | `splash_screen` | **Working** | Reads `auth_token` from preferences |
| 11 | Logout | `home_page`, `menu_page`, `main_page` | **Partially Working** | Client-side only. **No server-side revocation endpoint exists**, and no GetX controller is ever deleted, so the previous account's PII and report data survive logout in-process |
| 12 | Session-expiry detection | `main_page`, `home_page` | **Working** (was Broken) | ✅ `POST /user` verified live (HTTP 200, full profile). Previously logged the user out on *any* non-200 — including transport failures **and the backend's 404 empty states**. Now only 401/403 trigger logout |
| 13 | Biometric app lock | `app_lock_page`, `main.dart` | **Working** (was Broken) | Four separate defects fixed — see §7.3 |
| 14 | Light / dark theme | `appearance_page` | **Working** | Persisted; now awaited before first frame |
| 15 | Dashboard | `home_page` | **Partially Verified** | `GET /dashboard` verified live: returns **HTTP 404 `{"success":false,"data":"No report found"}`** for a report-less account. Empty state now handled; the populated path is **Not Verified**. Gauge needle misaligns when the title wraps (§3.2) |
| 16 | Health & functional scores | `score_page` | **Partially Verified** | `GET /reports` verified live: HTTP 404 `"No report found"`. Empty state now handled; populated path **Not Verified**. No loading state on the nutrition list |
| 17 | Microbiome composition | `microbiome_page` | **Partially Verified** | `GET /phylum` verified live: HTTP 404 `"No report found"`. Empty state now handled; populated path **Not Verified**. Fixed: unguarded `genera![0..2]` indexing |
| 18 | Bacterial function report | `bacterial_function_page` | **Partially Verified** | `GET /bacterial-functions` verified live: HTTP 404 `"No report found"`. Empty state now handled; populated path **Not Verified**. `healthScoreItem` is append-only and read via `.first` |
| 19 | Nutrition report | `nutrition_report_details_page` | **Partially Verified** | `GET /nutrition` verified live: HTTP 404 `"No report found"`. Empty state now handled; populated path **Not Verified**. Fixed: unguarded `scores[0]`/`scores[1]`. Ships garbled placeholder copy (§9.4) |
| 20 | Report detail / download | `kit_report_details_page`, `kit_report_download_page` | **Not Verified** | `POST /download/reports` emails a PDF |
| 21 | Kit registration (code entry) | `add_kit_page` | **Not Verified** | `POST /v1/kits/store` — the only `/v1/`-prefixed path in the app |
| 22 | Kit registration (barcode scan) | `add_kit_page` | **Working** (was Broken) | The re-entry guard was never cleared, so the scanner worked exactly **once per page visit** — a regression from the `mobile_scanner` 7.x migration in `22da444`. Fixed |
| 23 | My Kits — own kits | `my_kits_page` | **Partially Verified** | `GET /kits/mykits` verified live: HTTP 404 `{"success":false,"my_kits":[],"other_kits":[],"message":"You have not added any kit."}`. Empty state renders; populated path **Not Verified** |
| 24 | My Kits — kits given to others | `my_kits_page` | **Working** (was Broken) | Rendered `otherKitList[index]` but opened `myKitList[index]` → wrong kit shown, or `RangeError`. Fixed |
| 25 | Family member management | `individual_list_page` | **Working** (read path) | ✅ `GET /individuals` verified live — HTTP 200 with the account's own profile record. The two write endpoints were **not exercised** (they mutate real data). "Add Member" dialog is pre-filled with the previously edited member (§9.4) |
| 26 | Questionnaire module list | `question_module_page` | **Working** (was Broken) | `selectedKit = widget.kitInfo` was commented out, so the kit chosen on the previous screen was **discarded and answers were submitted against `kitList[0]`**. Fixed |
| 27 | Questionnaire | `questionnaire_page` | **Not Verified** | `GET /questions/{module}/{kit}`, `POST /answers/store`. 2,014 lines; the single largest file |
| 28 | Answer submission confirmation | `answer_submitted_page` | **Not Verified** | Follow-up module completion never refreshes the module list (§15) |
| 29 | Progress / CTA page | `progress_page` | **Partially Working** | Always shows the "Complete the Questionnaire" CTA regardless of state |
| 30 | Phone OTP request & verify | `phone_verification_page` | **Not Verified** | `POST /request/otp`, `POST /verify/otp`. Critical OTP overflow fixed |
| 31 | Profile edit | `edit_profile_page` | **Not Verified** | `POST /user/update`. Overwrites `TextEditingController` contents inside `build()` |
| 32 | Change password | `edit_profile_page` | **Not Verified** | `POST /user/update/password` |
| 33 | Delete account | `edit_profile_page` | **Not Verified** | `POST /user/delete` — **deliberately not exercised**; it would destroy the client's QA account |
| 34 | Blog list & detail | `blog_list_page`, `blog_details_page` | **Working** | ✅ **Verified live** — `GET /blogs` returns HTTP 200 with 17 well-formed articles |
| 35 | Blog share | `blog_details_page` | **Working** | Migrated to `share_plus` 13 |
| 36 | FAQ | `faq_category_page`, `faq_list_page` | **Working** | ✅ **Verified live** — `GET /faqs?type=general-info&locale=us` returns HTTP 200 with populated HTML-bodied entries |
| 37 | Contact us | `contact_us_page` | **Not Verified** | `POST /contact` requires auth |
| 38 | Reference page | `reference_page` | **Working** | Static local HTML asset |
| 39 | Shop — product list | `shop_page` | **Working** | ✅ **Verified live** — `GET /products?locale=us` returns the Shopify catalogue (after a 308 redirect to `www.`) |
| 40 | Shop — product detail | `product_details_page` | **Working** (was Partially Working) | Indexed `variants.edges[0]`, `tags[0]` and the image list unguarded. Fixed |
| 41 | Shop — checkout | `product_purchase_page` | **Not Verified** | **Deliberately not exercised** — a checkout request creates commerce state. Fully rewritten for `webview_flutter` 4.x with progress indicator and Android back handling |
| 42 | Shop — subscription purchase | — | **Not Implemented** | `ShopRepository.getSubscriptionUrl` exists and is never called. Subscription purchase is unreachable from the UI |
| 43 | Push notifications — receipt | `notification_service` | **Not Verified** | Requires a real FCM send to a provisioned device |
| 44 | Push notifications — token registration | `main_page` | **Working** (was Broken) | Rotated tokens were logged and dropped; iOS called `getToken()` before APNS registration and swallowed the error. Both fixed |
| 45 | Push notifications — tap handling | `notification_service` | **Working** (was Broken) | Pushed a **second** `MainPage` onto the stack, duplicating every controller and FCM listener. Now returns to the existing root route |
| 46 | Firebase Analytics | — | **Not Implemented** | Declared as a dependency with **zero** Dart usages. The native SDK still auto-collects sessions and screen views, so the dependency was retained rather than removed |
| 47 | Crash reporting | `main.dart`, `error_reporter` | **Working** (was Not Implemented) | `firebase_crashlytics` was declared with zero Dart wiring. Now fully wired. The Android Crashlytics **Gradle** plugin is still absent — see §16 |
| 48 | Deep links | — | **Not Implemented** | No `CFBundleURLTypes`, no Android intent filters beyond `MAIN`/`LAUNCHER`, no route table |
| 49 | Kit code pre-validation | — | **Deprecated** | `POST /check/kit/status` is implemented and never called |
| 51 | Recommended foods endpoint | — | **Deprecated** | `GET /recommended/foods` verified live: responds (404 `"No report found"`) but is unreachable from the UI |
| 50 | Recommended foods / supplements / bacteria lists | — | **Deprecated** | `GET /recommended/foods`, `GET /supplements`, `GET /bacteria` are implemented and unreachable from the UI |

**No mocked features were found.** No endpoint anywhere in the app returns fabricated data.

### 7.3 The App Lock security cluster

"App Lock" was advertised in Settings but was substantially non-functional. Four defects compounded:

1. **A preference-load race bypassed the lock entirely.** `BiometricController.onInit()` read the
   stored flag asynchronously while the launch gate read `isBiometricEnabled.value` synchronously from
   a post-frame callback — on a slow preference read the gate saw `false` and went straight to the app.
   *Fixed:* the flag is now awaited in `main()` before `runApp`.
2. **The lock never re-engaged.** `_MyAppState` mixed in `WidgetsBindingObserver` but never called
   `addObserver`, and never overrode `didChangeAppLifecycleState` — so the lock applied at cold start
   only. Backgrounding and resuming left the app unlocked. *Fixed:* the observer is registered and
   re-locks on resume, with a re-entry guard so the biometric prompt (which itself backgrounds the
   app) cannot trigger an authentication loop.
3. **The lock could be switched off without authenticating.** *Fixed:* disabling now requires a
   successful authentication first.
4. **`biometricOnly: true` could lock a user out permanently.** A user whose fingerprint sensor failed
   had no device-passcode fallback and landed on a dead-end failure page. *Fixed:* passcode fallback
   is now allowed.

---

## 8. API Audit

### 8.1 Backend surface

| Property | Value |
|---|---|
| Main API | `https://app.genofax.com/api` |
| Shop API | `https://genofax.com/api` → **308-redirects** to `https://www.genofax.com/api` |
| Endpoints defined | **38** across 5 repository classes |
| Authenticated | 31 (bearer token) |
| Unauthenticated | 7 (`/login`, `/register`, `/send/reset/password/email`, `/app/version/...`, `/blogs`, and 4 shop endpoints) |
| HTTP client | `package:http` 1.7.0 — no Dio, no interceptors, no generated client |
| Environment config | **None.** No `.env`, no `--dart-define`, no flavors |

### 8.2 The debug/release switch is a no-op

```dart
static const String BASE_URL_DEBUG    = "https://app.genofax.com/api";
static const String BASE_URL_RELEASED = "https://app.genofax.com/api";
static const String BASE_URL = kReleaseMode ? BASE_URL_RELEASED : BASE_URL_DEBUG;
```

Both branches are byte-identical. **Debug builds therefore hit production.** There is no staging
environment configured anywhere in the project. This was left unchanged — inventing a staging URL
would be worse than documenting the gap.

### 8.3 Endpoints verified against the live backend

Only read-only, unauthenticated endpoints were exercised. Nothing was created, modified, or deleted.

| Endpoint | Result | Finding |
|---|---|---|
| `GET /app/version/genofax/ios` | HTTP 200 | `{"version":"1.2.5","version_code":null,"is_mandatory":true,"platform":"ios"}` |
| `GET /app/version/genofax/android` | HTTP 200 | `{"version":"1.2.6","version_code":27,"is_mandatory":true,"platform":"android"}` |
| `GET /blogs` | HTTP 200, 93 KB | 17 articles, all fields well-formed |
| `GET /products?locale=us` | HTTP 308 → 200 | Shopify catalogue returned from the `www.` host |
| `GET /products?locale=au` | HTTP 308 → 200 | Reachable |
| `GET /products?locale=bd` | HTTP 308 → 200 | Reachable |

**The version endpoint probe resolved a real cross-platform bug.** `others_repository.dart` hardcoded
the platform segment to `ios`, so **Android builds were version-gated against the iOS release
record** — a record whose `version_code` is `null`. The live `android` record exists and returns
`version_code: 27`, which is below the installed build 36, so correcting the segment is verifiably
safe today (no user is newly force-updated). This is now fixed.

> ⚠️ **Note for the backend team:** both records carry `"is_mandatory": true`. The moment
> `version_code` on either record exceeds a user's installed build, that user gets a hard update wall
> with no dismiss option. The iOS record's `version_code` is `null`, which the client previously
> coerced to the magic constant `26`; it now coerces to `0`, so a null can no longer trigger a
> spurious update wall.

### 8.4 Systemic defects — all fixed

| # | Defect | Scope | Fix |
|---|---|---|---|
| 1 | **Zero request timeouts.** Dart's HTTP client has no default request timeout, so a hung connection never completed and the UI spun forever | All 38 endpoints | `ApiClient.send()` applies a 30-second timeout to every request |
| 2 | **Zero `try`/`catch`.** Not one network call in any repository or controller was guarded | All 38 endpoints | Transport failures now become a typed `ApiException` with a user-safe message; controllers use an `ApiStateMixin.guard()` that resets loading flags in `finally` and reports to Crashlytics |
| 3 | **16 endpoints parsed the body with no status check.** Model factories cast required fields without null checks, so any 401/422/500/HTML body threw an opaque `TypeError` | 16 endpoints | `ApiClient.jsonBody()` gates on status and emptiness, extracting the server's own `message` where present, before any factory runs |
| 4 | **`Authorization: Bearer …` hand-built inline in 27 places** | 5 repositories | Single `ApiClient.authHeaders` getter |
| 5 | **A static header map captured an empty token at class-load time**, so `/login`, `/register` and `/send/reset/password/email` sent a literal `Bearer ` | 3 endpoints | Unauthenticated endpoints now send no `Authorization` header |
| 6 | **Three `static http.Client()` instances declared and never used** — every request opened a fresh connection with no keep-alive | 3 repositories | Dead fields removed |
| 7 | **FCM token response awaited and discarded** with no status check | `POST /user/store/token` | Now error-handled and reported |
| 8 | **`getErrorMessage()` called `jsonDecode` with no guard** — the error handler itself crashed on any HTML or empty error body | All error paths | Guarded; falls back to the status code |

### 8.5 Endpoint inventory

| Endpoint | Auth | Status check | Consumer |
|---|---|---|---|
| `POST /login` | — | ✅ caller | `LoginPage` |
| `POST /register` | — | ✅ caller | `RegistrationPage` |
| `POST /send/reset/password/email` | — | ✅ caller | `PasswordResetPage` |
| `POST /user/update/password` | ✅ | ✅ caller | `EditProfilePage` |
| `POST /user` (probe) | ✅ | ✅ caller | `MainPage`, `HomePage` |
| `POST /user` (parsing) | ✅ | ✅ repo | `AuthController` |
| `POST /user/update` | ✅ | ✅ caller | `EditProfilePage` |
| `POST /user/delete` | ✅ | ✅ caller | `EditProfilePage` — verb should be `DELETE` |
| `POST /user/store/token` | ✅ | ✅ *(added)* | `MainPage`, token-refresh listener |
| `POST /request/otp` | ✅ | ✅ caller | `EditProfilePage`, `PhoneVerificationPage` |
| `POST /verify/otp` | ✅ | ✅ caller | `PhoneVerificationPage` |
| `POST /v1/kits/store` | ✅ | ✅ caller | `AddKitPage` — only `/v1/` path in the app |
| `POST /check/kit/status` | ✅ | — | **never called** |
| `GET /kits` | ✅ | ✅ *(added)* | `KitController`, `QuestionModulePage` |
| `GET /kits/mykits` | ✅ | ✅ *(added)* | `MyKitsPage` |
| `GET /individuals` | ✅ | ✅ *(added)* | `AddKitPage`, `IndividualListPage` |
| `POST /individuals/store` | ✅ | ✅ caller | `IndividualListPage` |
| `POST /individuals/{id}/update` | ✅ | ✅ caller | `IndividualListPage` — verb should be `PUT`; `id` sent in both path and body |
| `GET /reports` | ✅ | ✅ *(added)* | `ScorePage` |
| `GET /nutrition` | ✅ | ✅ *(added)* | `NutritionReportDetailsPage` |
| `GET /dashboard` | ✅ | ✅ *(added)* | `HomePage` — called from inside `build()` behind a one-shot flag |
| `GET /recommended/foods` | ✅ | ✅ *(added)* | **never called** |
| `GET /bacteria` | ✅ | ✅ *(added)* | effectively dead |
| `GET /supplements` | ✅ | ✅ *(added)* | **never called** |
| `GET /phylum` | ✅ | ✅ *(added)* | `MicrobiomePage` |
| `GET /bacterial-functions` | ✅ | ✅ *(added)* | `BacterialFunctionPage` |
| `POST /download/reports` | ✅ | ✅ caller | `KitReportDownloadPage` |
| `GET /faqs` | ✅ | ✅ *(added)* | `FaqListPage` — query params now properly encoded |
| `GET /app/version/genofax/{platform}` | — | ✅ *(added)* | `SplashScreen` — **platform segment fixed** |
| `POST /contact` | ✅ | ✅ caller | `ContactUsPage` |
| `GET /blogs` | — | ✅ *(added)* | `BlogListPage` |
| `GET /modules/{kitId}` | ✅ | ✅ *(added)* | `QuestionModulePage` |
| `GET /questions/{moduleId}/{kitId}` | ✅ | ✅ *(added)* | `QuestionnairePage` |
| `POST /answers/store` | ✅ | ✅ caller | `QuestionnairePage` |
| `GET {shop}/products` | — | ✅ *(added)* | `ShopPage`, `ShopController` |
| `GET {shop}/products/{handle}` | — | ✅ *(added)* | `ProductDetailsPage` |
| `GET {shop}/products/checkout/{variants}` | — | ✅ *(added)* | `ProductDetailsPage` |
| `GET {shop}/products/checkout/subscription/{variants}` | — | ✅ *(added)* | **never called** |

### 8.6 Items requiring backend or client involvement

| Item | Why |
|---|---|
| **No server-side logout.** No `/logout` or token-revocation endpoint exists | A stolen device token stays valid until the backend expires it. Requires a new endpoint |
| **No refresh token, no expiry metadata** | The client cannot pre-emptively refresh; it discovers expiry only via a 401 |
| **`is_mandatory: true` on both version records** | A product decision with a hard user-facing consequence (§8.3) |
| **Which package id is the live Play Store listing** | Determines whether the in-app update link works (§5.3) |
| **Whether an `android` version record should gate Android** | Now fixed client-side; the backend should confirm the record is maintained |
| **Shop host canonicalisation** | `genofax.com` 308-redirects to `www.genofax.com`; every shop request pays a redirect round-trip. **Not changed** — the brief forbids altering API URLs. Recommend updating `BASE_URL_SHOP` once the client confirms |
| **`POST /user` used as a read** | Should be `GET`; changing it is a contract change |

---

## 9. Bugs and Technical Debt

### 9.1 Critical findings (13)

| # | Finding | Area | Status |
|---|---|---|---|
| 1 | Android build hard-blocked by imperative `apply from: flutter.gradle` | Build | ✅ Fixed |
| 2 | `shared_preferences_android` 2.1.4 referenced the removed v1 embedding | Build | ✅ Fixed |
| 3 | No global error handling anywhere; Crashlytics declared with zero Dart wiring | Architecture | ✅ Fixed |
| 4 | Splash could deadlock forever: `int.parse('Unknown')` on an un-awaited `package_info` race | Launch | ✅ Fixed |
| 5 | Zero `try`/`catch` and zero timeouts in the entire repository and controller layer | Data | ✅ Fixed |
| 6 | 17 of 18 model parses ran on the response body with no HTTP status check | Data | ✅ Fixed |
| 7 | `VersionInfoResponse.fromJson` contradicted its own nullable declaration | Data | ✅ Fixed |
| 8 | Rotated FCM tokens were never sent to the backend | Push | ✅ Fixed |
| 9 | iOS `getToken()` called before APNS registration; error swallowed | Push | ✅ Fixed |
| 10 | Android not orientation-locked while iOS was; six non-scrollable full-height `Column`s | Android UI | ✅ Fixed |
| 11 | OTP entry row overflows on 360 dp Android devices | Android UI | ✅ Fixed |
| 12 | Login and password-reset bodies overflow when the Android keyboard opens | Android UI | ✅ Fixed |
| 13 | Release builds signed with the debug keystore; no release signing exists | Release | ⚠️ **Documented — needs client signing material** |

### 9.2 Confirmed functional bugs fixed

| Finding | File | Consequence |
|---|---|---|
| "Kits Given to Others" rendered `otherKitList[index]` but opened `myKitList[index]` | `my_kits_page.dart` | Wrong kit shown in the dialog, or a `RangeError` when the lists differ in length |
| `selectedKit = widget.kitInfo` was commented out | `question_module_page.dart` | **The kit chosen on the previous screen was discarded and answers were submitted against `kitList[0]`** — a data-integrity defect |
| Barcode scan re-entry guard never cleared | `add_kit_page.dart` | The scanner worked exactly once per page visit. Regression from the `mobile_scanner` 7.x migration in `22da444` |
| `genera![0..2]` indexed unconditionally | `microbiome_page.dart` | `RangeError` blanked the whole Microbiome tab for any phylum reported with fewer than three genera |
| `scores[0]` / `scores[1]` indexed unconditionally | `nutrition_report_item_widget.dart` | `RangeError` on a short score list |
| `variants.edges[0]`, `tags[0]`, image list indexed unconditionally | `product_details_page.dart` | Crash on a product with no purchasable variant |
| `authResponse.access_token!` force-unwrapped | `login_page.dart` | Crash on a 200 response without a token |
| `_loadUserProfile()` logged the user out on **any** non-200 | `main_page.dart` | A network blip signed the user out |
| `getErrorMessage()` called `jsonDecode` unguarded | `extensions.dart` | The error handler crashed on any HTML or empty error body |
| `split("/")[1]` on the timezone identifier | `country_detector.dart` | `RangeError` on single-segment identifiers such as `UTC` |
| Notification tap pushed a duplicate `MainPage` | `notification_service.dart` | Stacked `MainPage`s, each re-registering every FCM listener |
| `MainPage.dispose()` disposed shared GetX singletons | `main_page.dart` | GetX use-after-dispose crash on logout/re-login |
| `phylumChartColors[index]` unclamped | `kit_controller.dart` | `RangeError` once the backend returns more phyla than the fixed palette holds |

### 9.3 Technical debt inventory

| Metric | Before | After |
|---|---|---|
| `try` blocks in the codebase | 8 | 60+ |
| Request timeouts | 0 | all 38 endpoints |
| Analyzer errors | — | **0** |
| Analyzer warnings + infos | 169 | 156 |
| `use_build_context_synchronously` violations | 37 | 34 |
| `TextEditingController`s with no `dispose()` | 35 across 9 files | 35 *(open)* |
| Force-unwraps (`!`) on API-sourced nullable fields | 194 | ~180 *(open)* |
| `Get.put()` call sites for 8 controllers | 31 | 31 *(open)* |
| Dead repository/controller methods | 6 | 5 *(1 removed)* |
| Unused `*ToJson` serializers | 19 | 19 *(open)* |
| Widget tests | 1 (unmodified template) | 1 *(open)* |

### 9.4 Remaining lower-severity findings

Duplicated code: `openAppInAppStore` (×3), `_launchUrl` (×3), inline `getErrorMessage()`
re-implementations (×4), "Nothing to show" empty states (×4), the country picker (×2), segmented
progress bars (×2), reference cards (×2), `_logoutUser` (×3). Dead code: `_bacterialLevel`,
`_getBorderRadius`, `_getIconColor` branches, 3 dead expression statements. Naming:
`ReportDetailsPage` does not match its file name; `getBolgList` was a typo (now `getBlogList`);
`NotificationService.dart` violated Dart file naming (now `notification_service.dart`). Copy: garbled
placeholder text ships in the nutrition report screen, and password-reset error messages are prefixed
with the literal string `"message"`.

---

## 10. Performance and Stability

| Observation | Impact | Status |
|---|---|---|
| **No connection reuse.** Three `static http.Client()` fields were declared and never used; every request opened a fresh TLS connection | Extra handshake per request | Dead fields removed; a shared client is a recommended follow-up (§16) |
| **`GET /dashboard` is called from inside `build()`** behind a one-shot `isApiCalled` flag | Fragile; a rebuild at the wrong moment duplicates the request | Open — needs a controller lifecycle refactor |
| **`healthScoreItem` is append-only and read via `.first`** | Permanently pins the first-ever fetched report; a refresh never takes effect | Open |
| **`IntrinsicHeight` added to two auth screens** | Adds an extra layout pass on two simple, non-scrolling-heavy pages | Accepted — it is the canonical way to keep `Spacer()` inside a scroll view |
| **Image cache never cleared on logout** | `flutter_cache_manager` keeps 200 objects / 30 days of the previous account's images | Open — privacy-relevant |
| **35 undisposed `TextEditingController`s** | Leaks per screen visit | Open |
| **`AnimatedSwitcher` rebuilds the whole tab on every change** | Minor | Acceptable |
| **No `const` on many widget constructors** (mutable fields block it) | Extra rebuilds | Two fixed (`AddKitPage`, `LoginPage`); ten remain |
| **Startup is now fully sequential**: Firebase → preferences → theme + biometric (parallel) → `runApp` | Correct ordering removed two races; adds a small, bounded delay before the first frame | Accepted — correctness over milliseconds |

---

## 11. Security and Configuration Review

> No secrets, tokens, keys, passwords, or private user data appear anywhere in this report.

| # | Finding | Severity | Status |
|---|---|---|---|
| 1 | **Session token stored in plaintext.** The bearer token is written to `SharedPreferences` / `NSUserDefaults`. No `flutter_secure_storage`, Keychain, or `EncryptedSharedPreferences` is used anywhere | High | ⚠️ **Partially mitigated** — see below |
| 2 | **Android Auto Backup was enabled by default**, so the plaintext token was copied off-device to Google's cloud backup and to new devices via device-to-device transfer | High | ✅ **Fixed** — `fullBackupContent` and `dataExtractionRules` now exclude `FlutterSharedPreferences.xml` from both cloud backup and device transfer |
| 3 | **`android:usesCleartextTraffic="true"`** was set although every API base URL is HTTPS and `lib/` contains zero `http://` URLs | Medium | ✅ **Fixed** — removed |
| 4 | **No server-side logout.** Logout clears local state only; the token stays valid on the server | High | ⚠️ Requires a backend endpoint (§8.6) |
| 5 | **No GetX controller is ever deleted.** `Get.delete`/`Get.reset` appear zero times, so after logout the previous account's PII and microbiome report data remain in memory | Medium | ⚠️ Open — needs a `Get.reset()` on logout plus a cache purge |
| 6 | **Image cache and WebView checkout cookies are never cleared on logout** | Medium | ⚠️ Open |
| 7 | **No certificate pinning** | Low | Open — acceptable for this threat model; ATS and network security config carry the baseline |
| 8 | **Debug builds hit production** (§8.2) | Medium | Documented; no staging environment exists |
| 9 | **Release keystore absent** (§5.3) | Critical | Documented — client action |
| 10 | **No `PrivacyInfo.xcprivacy`; ad-tracking frameworks linked without ATT** (§6.1) | High | Documented — App Store review risk |
| 11 | Query parameters were interpolated raw into URL strings | Low | ✅ Fixed for `/faqs`; Shopify `handle`/`gid://` paths deliberately left verbatim because the backend expects that form |

### 11.1 On the plaintext token

Moving the token to encrypted storage is the correct end state, but it is **not** a drop-in change:
existing users' tokens live in `SharedPreferences`, so a migration path is required (read-once from
the old location, write to secure storage, delete the old key) and it must be verified with a live
login **on both platforms**. A QA account became available late in the engagement and Android login
was verified end to end, but no iOS device or signing identity was available to verify the Keychain
half of that migration. Shipping it verified on one platform only would risk logging out the entire
iOS installed base.

What *was* done instead is the part that is both high-value and verifiable within this engagement:
**the token can no longer leave the device through Android backup or device transfer.** The
migration is specified as the first item in §16.2.

### 11.2 Configuration preserved

Per the audit constraints, none of the following were altered: bundle identifiers, application IDs,
Firebase configuration files, API base URLs, deep-link configuration, push notification
configuration, or OAuth configuration. No credentials or environment values were invented. Where
configuration is missing, it is documented rather than fabricated.

---

## 12. Testing Results

> Nothing in this section is claimed unless it was executed and the result observed.
> Items that could not be exercised are listed in §12.6 as **Not Verified**, never as
> working or broken.

### 12.1 Test environment

| | |
|---|---|
| Android device | Emulator `emulator-5554`, AVD `Medium_Phone_API_37.0`, **API 37** |
| Android screen | 1080 × 2400 px @ 420 dpi → **411 dp logical width** |
| iOS toolchain | Xcode 27.3 (27C47), CocoaPods 1.17.0, macOS darwin-arm64 |
| Flutter | 3.50.1 · Dart 3.14.0 (stable, engine `ae9b586f34`) |
| Account | QA account supplied by the client; `has_report=false`, `has_kit=false`, `is_phone_verified=false`, `is_email_verified=true` |

### 12.2 Build verification

| Target | Command | Result |
|---|---|---|
| Android debug | `flutter build apk --debug` | ✅ **Succeeds** — `app-debug.apk` |
| Android release | `flutter build apk --release` | ✅ **Succeeds** — `app-release.apk`, 78.9 MB — but **debug-signed**; `apksigner` reports `Signer #1 certificate DN: C=US, O=Android, CN=Android Debug` |
| iOS debug (unsigned) | `flutter build ios --debug --no-codesign` | ✅ **Succeeds** in 36.4 s — `Runner.app` |
| iOS release (unsigned) | `flutter build ios --release --no-codesign` | ✅ **Succeeds** in 56.7 s — `Runner.app`, 31.3 MB |
| Static analysis | `flutter analyze` | ✅ **0 errors** |

All four rows were executed against the **final** state of the tree, after the design and
code-quality passes.

The iOS build is the more important of the two results. The dependency work moved
**69 packages**, including two with breaking API changes (`share_plus` 9 → 13,
`webview_flutter` 3 → 4) and a Dart-level migration off `package_info` and
`flutter_native_timezone`. iOS compiles cleanly against all of it, so the Android repair
was achieved **without regressing the platform that already worked**.

### 12.3 Static analysis

| | Before | After |
|---|---|---|
| Errors | 0 (the project could not build for other reasons) | **0** |
| Total issues | 169 | **132** |

Of the 132 remaining, **75 are the single unavoidable `package:flutter/material.dart`
deprecation** — Flutter 3.50 deprecates it in favour of `package:material_ui/material_ui.dart`.
Migrating is a mechanical but repository-wide change that alters every file's imports; it was
deliberately **not** undertaken during a stabilisation engagement and is recorded in §16.2.
Excluding that single advisory, **57 issues remain**, none of them errors.

Cleared outright during this engagement: all unused imports, all unused declarations, all
`print` calls, all `withOpacity` deprecations, and 501 missing `const` constructors.

### 12.4 Android on-device regression results

Each row was observed directly on the emulator, with `logcat` captured for the whole run.

| # | Scenario | Result |
|---|---|---|
| 1 | Cold start → splash → onboarding → login | ✅ Pass |
| 2 | Login with the QA account | ✅ Pass — `POST /login` 200 in 0.16 s |
| 3 | Session restored across force-stop and relaunch | ✅ Pass |
| 4 | Home / Progress tab render | ✅ Pass |
| 5 | My Kits tab render | ✅ Pass — **empty state renders instead of hanging** (see below) |
| 6 | More tab render | ✅ Pass |
| 7 | Scores and Microbiome tabs | ⚠️ **Gated by design** — `changeTab` blocks indices 1 and 2 while `hasReport` is false, so they are unreachable for this account |
| 8 | Back button from a non-home tab | ✅ Pass — returns to Home, app stays alive |
| 9 | Back button from Home | ✅ Pass — "Close Genofax?" dialog; `MainActivity` still resumed |
| 10 | Status-bar icon contrast, light theme | ✅ Pass — dark icons on the light scaffold |
| 11 | Status-bar icon contrast, dark theme | ✅ Pass — light icons on the dark scaffold |
| 12 | Version-check timeout | ✅ Pass — **fails open** twice (30 s timeout, then a genuine network loss) and proceeds rather than stranding the user |
| 13 | Layout overflow sweep | ✅ Pass — **zero** `overflowed by` / `RenderFlex` entries across every screen visited |
| 14 | Runtime exception sweep | ✅ Pass — **zero** `RangeError`, `NoSuchMethodError` or `is not a subtype` entries |

#### The two findings this surfaced

**The report-less empty state (Critical, now fixed and verified).** This backend answers
`GET /kits/mykits` for a user with no kit as **HTTP 404** carrying
`{"success":false,"data":[],"message":"You have not added any kit."}`, and the seven report
endpoints answer **404** with `"data": "No report found"` — a *string* where the models expect a
list. The original code called `.map()` on that string without checking the status code, so every
report-less account hit a `NoSuchMethodError` and a permanent spinner. After the fix, My Kits
renders its **"Nothing to show"** empty state. This was confirmed live on device, and it is the
single most consequential behavioural repair in this engagement.

**A `setState() during build` fault that the new error handling exposed.** Once
`runZonedGuarded` and `PlatformDispatcher.onError` were installed, a previously silent error
became visible: `_ProgressPageState.initState` called `AuthController.fetchUserProfile`, whose
`isLoading.value = true` executed *before* the method's first `await` — that is, inside the build
phase — marking an already-built ancestor `Obx` dirty. This was **systemic**: 17 screens start a
fetch from `initState`, and one starts it from `build`. It was fixed centrally rather than at the
17 call sites (§13.3) and the error is absent from every subsequent run.

### 12.4a Release-build smoke test

Debug builds are not sufficient evidence for a release artifact: release runs AOT-compiled and, on
AGP 9, with a different set of build-type defaults. Testing the release APK on device found a
**release-only defect that debug could not have revealed**.

> **AGP 9 enables R8 by default.** The old Groovy build left `minifyEnabled` off; the migrated
> Kotlin DSL inherited AGP 9's new default of **on**. R8 then stripped Firebase's reflectively
> loaded `ComponentRegistrar` classes, so `Firebase.initializeApp()` never completed and the first
> Firebase call threw `[core/no-app] No Firebase App '[DEFAULT]' has been created`. The visible
> symptom was a **blank screen immediately after login** — in release only.

The warning that gave it away had been present all along and was initially dismissed as benign:
`ComponentDiscovery: NoSuchMethodException: com.google.firebase.crashlytics.CrashlyticsRegistrar.<init>`.
The `-ktx` registrar warnings beside it genuinely are benign, which is what made it easy to miss.

`isMinifyEnabled` and `isShrinkResources` are now set to `false` **explicitly**, so the build no
longer depends on an AGP default that changed underneath it. Re-enabling R8 is tracked in §15.2.

After the fix, on the release APK:

| Scenario | Result |
|---|---|
| Fresh install → onboarding | ✅ Pass |
| Login with the QA account | ✅ Pass — reaches the Progress screen |
| Firebase initialises | ✅ Pass — no `[core/no-app]`; the `POST_NOTIFICATIONS` prompt appears, which also confirms the manifest permission added in §13.6 |
| Session restored across relaunch | ✅ Pass |
| Tab sweep (My Kits, More, Home) | ✅ Pass — process stayed alive, no exceptions |
| Status-bar contrast, light theme | ✅ Pass |

### 12.5 Live API verification

Twelve endpoints were exercised against the production backend. All calls were **read-only**; no
record was created, modified, deleted or purchased.

| Endpoint | Result |
|---|---|
| `POST /login` | 200 in 0.16 s |
| `POST /user` | 200 — profile returned |
| `GET /individuals` | 200 — 1 record |
| `GET /faqs?type=general-info&locale=us` | 200 — 3,898 B |
| `GET /blogs` | 200 — 93 KB, 17 articles |
| `GET /products?locale={us,au,bd}` | 308 → 200, Shopify catalogue |
| `GET /app/version/genofax/ios` | 200 — `version_code: null` |
| `GET /app/version/genofax/android` | 200 — `version_code: 27` |
| `GET /kits`, `/kits/mykits` | 404 — "no kit" sentinel |
| `/reports`, `/nutrition`, `/dashboard`, `/phylum`, `/bacteria`, `/recommended/foods`, `/supplements`, `/bacterial-functions` | 404 — "No report found" sentinel |

The two version endpoints are worth calling out: the client hard-coded the `/ios` segment on
**both** platforms. That endpoint returns `version_code: null`, while the Android endpoint returns
`27`. The hard-coding was therefore a real Android defect, and correcting it is safe today because
27 is below the installed build number (36) — the update gate stays closed.

### 12.6 What was *not* tested, and why

| Area | Status | Reason |
|---|---|---|
| Kit registration, barcode scanning | **Not Verified** | Would create real records against production. Out of bounds without a test environment. |
| Product purchase / checkout | **Not Verified** | Would transact against a live Shopify store. |
| Phone verification (OTP) | **Not Verified** | Would send a real SMS to a real number. |
| Registration, password reset | **Broken (backend)** | The client confirmed the SMTP server is down, so no verification mail is sent. Client-side code paths were reviewed but cannot complete. |
| The five report screens | **Not Verified** | The QA account has no report, and `changeTab` gates the Scores and Microbiome tabs on `hasReport`, so those screens could not be reached in the UI at all. Their endpoints were confirmed to return the 404 sentinel over HTTP, and the shared handling of that sentinel was confirmed on device via My Kits — but neither the empty nor the populated rendering of these five screens was observed. |
| Push notification delivery | **Not Verified** | `getToken` fails on this emulator with `AUTHENTICATION_FAILED` (no Play-services Firebase credential for this package). The failure is now caught and reported rather than crashing, but delivery itself is unproven. |
| iOS runtime behaviour | **Not Verified** | iOS **compiles**, but no simulator run or signed device install was performed. No iOS runtime claim is made anywhere in this report. |
| Biometric App Lock on hardware | **Not Verified** | Emulators do not provide a trustworthy biometric sensor. |

---

## 13. Fixes Implemented

93 files changed (+2,333 / −2,238) against baseline `22da444`, plus 6 new source files.

### 13.1 Build and toolchain — the blocker

The Android target could not be built at all. `android/settings.gradle` and
`android/app/build.gradle` used `apply from: "…/flutter.gradle"`, a mechanism Flutter removed in
3.50; those SDK files are now stubs whose entire body throws `GradleException`.

| Change | Detail |
|---|---|
| Migrated to the declarative Kotlin DSL | `settings.gradle.kts`, `build.gradle.kts`, `app/build.gradle.kts` replace the three Groovy files |
| Plugin versions raised to Flutter 3.50.1's floor | AGP 9.3.1, Gradle 9.5.0, Kotlin 2.4.20, Java 17 |
| Declared the AGP `namespace` | `com.genofax.ios.app`; removed the forbidden `package=` from the manifest |
| Enabled core-library desugaring | `flutter_local_notifications` requires `java.time` below API 26 |
| Declared `minSdk` honestly as 24 | Six transitive plugins force 24 via the manifest merger, so the previous 23 was unachievable. Caught by inspecting the built artifact, not the source — see §5.1 |
| Disabled R8 explicitly for release | AGP 9 enabled minification by default, which broke Firebase initialisation in release only (see below) |
| Removed `android.enableJetifier` | Obsolete; AndroidX-only dependency graph |

**Application ID, bundle identifier, Firebase configuration, API base URLs, deep links and push
configuration were carried across unchanged.**

### 13.2 Data layer

There was **no error handling anywhere in the data layer**: zero `try`/`catch` and zero timeouts
across all five repositories and six of seven controllers; 17 of 18 JSON models parsed without
first checking the HTTP status code.

| Change | Detail |
|---|---|
| New `ApiClient` | Central 30 s timeout; maps `TimeoutException`, `SocketException`, `ClientException` and `HandshakeException` onto a typed `ApiException` |
| Status gate before every parse | `ApiClient.jsonBody` throws on non-2xx or empty bodies instead of handing malformed data to `fromJson` |
| `ApiException.isNotFound` | Lets the controllers treat this backend's 404 sentinel as an empty state rather than an error |
| Auth header fixed | A `static` header map captured an empty token at class-load time; headers are now built per request |
| Platform segment fixed | `getVersionInfo` sent `/ios` on Android |
| Dead code removed | Three unused `static http.Client` fields, a stray `import 'dart:ffi'`, and `ShopController.fetchProductDetails` |
| Typos and types | `getBolgList` → `getBlogList`; untyped `kitId` → `int kitId`; query parameters built with `Uri.replace` |

### 13.3 Lifecycle and error handling

| Change | Detail |
|---|---|
| Global error capture | `runZonedGuarded` + `FlutterError.onError` + `PlatformDispatcher.onError`, all routed to Crashlytics |
| Crashlytics wired | The dependency was declared with **zero** Dart wiring; crash reporting never worked |
| `ApiStateMixin.guard` | One place that owns loading state, error state, 404-as-empty, and Crashlytics reporting; replaced six copies of the same `try`/`finally` block |
| **Build-phase deferral** | `guard` now waits for the frame to finish before touching any observable, which fixes the `setState() during build` fault for all 17 `initState` call sites and the one `build` call site at once, rather than patching each |
| Startup ordering | Firebase → preferences → theme + biometric → `runApp`, sequenced to remove two races |
| Splash fails open | A failed or slow version check no longer strands the user on the splash screen |
| Singletons no longer disposed | `MainPage.dispose` was tearing down shared GetX controllers still in use elsewhere |

### 13.4 Android UI repair

| Change | Detail |
|---|---|
| System bar styling | Android inferred status-bar icon colour from a transparent AppBar and painted white icons onto the light scaffold; explicit `SystemUiOverlayStyle` per theme |
| `SafeArea` | Added to the auth screens and others that drew under the status bar and gesture bar |
| Keyboard-safe auth screens | `SingleChildScrollView` + `ConstrainedBox(minHeight:)` + `IntrinsicHeight`, the canonical way to keep `Spacer()` usable inside a scroll view |
| OTP field | Six fixed-width boxes overflowed below ~360 dp; width is now derived from the available constraints and clamped |
| Fixed-height inputs | `height: 45` forced clipping at large text scales; now a `minHeight` constraint |
| Text-scale clamping | `MediaQuery.withClampedTextScaling(1.0 – 1.3)` |
| Orientation lock | `android:screenOrientation="portrait"` — the layouts were never designed for landscape |
| Back button | `PopScope`: a non-home tab returns to Home; Home asks before exiting, instead of killing the app on the first press |
| Overflow guards | Two `Row` overflow classes fixed; `Expanded` added where a `Column` was unbounded |

### 13.5 Confirmed functional bugs fixed

| Bug | Effect before |
|---|---|
| `my_kits_page` showed `myKitList[index]` in the "given to others" tab | Wrong kit's details in the popup |
| `question_module_page` ignored its `kitInfo` argument | A pre-selected kit was silently discarded |
| `add_kit_page` kept `isScanning` as a mutable widget field | Barcode scanner worked once per widget instance |
| `nutrition_report_item_widget` indexed `scores[0..2]` unguarded | `RangeError` on short score lists |
| `processPhylumData` indexed a fixed 11-colour palette | `RangeError` with 12+ phyla; now wraps |
| `microbiome_page` indexed `genera[0..2]` unguarded | `RangeError` with fewer than 3 genera |
| `AuthResponse.fromJson` assumed `data` is a map | Crash on an error-shaped response |
| `VersionInfo` defaulted `version_code` to a magic `26` | Wrong update decisions on a malformed payload |

### 13.6 Security

| Change | Detail |
|---|---|
| Cleartext traffic disabled | `android:usesCleartextTraffic="true"` removed |
| Token excluded from backup | `backup_rules.xml` + `data_extraction_rules.xml` exclude `FlutterSharedPreferences.xml`, so the session token can no longer leave the device via Auto Backup or device-to-device transfer |
| App Lock hardened | Disabling the lock now requires a successful authentication; lifecycle re-lock on resume; no dead-end lockout |
| `POST_NOTIFICATIONS` declared | Required from Android 13 |
| `taskAffinity=""` | Mitigates task-hijacking |
| Advisories cleared | `archive` GHSA-9v85-q87q-g4vg and GHSA-r285-q736-9v95, via the upgrade to 3.6.1 |

### 13.7 New source files

| File | Purpose |
|---|---|
| `lib/repository/api_client.dart` | Timeouts, typed `ApiException`, status gate |
| `lib/controller/api_state_mixin.dart` | Loading + error + 404 + build-phase handling for controllers |
| `lib/utils/error_reporter.dart` | Single Crashlytics entry point |
| `lib/service/notification_service.dart` | Replaces `NotificationService.dart`; APNS wait, token refresh persistence, subscription disposal |
| `lib/widgets/input_field_shell.dart` | Shared input chrome with a focus ring |
| `android/app/src/main/res/xml/{backup_rules,data_extraction_rules}.xml` | Backup exclusions |

---

## 14. Design Modernization

### 14.1 Principle

The brief was to modernize *tastefully* while preserving brand identity. The Genofax palette is
the brand: deep slate `#15282E`, deep teal `#115D59`, green-teal `#199E83`, mint highlight
`#00DBB8`, amber `#F2AA52`. **Every one of those values is unchanged.** What was modernized is the
*grammar* around them — radii, leading, focus states, and component consistency — not the identity
itself.

The existing design system was in better shape than the rest of the codebase: semantic colour
tokens, a light/dark pair, and a spacing scale already existed. The work was to finish it rather
than replace it.

### 14.2 What changed

| Area | Before | After | Why |
|---|---|---|---|
| **Corner radii** | 6 / 8 px | 8 / 12 / 16 / pill | 6 px reads as a 2015-era Android app. A four-step scale gives cards, inputs and chips distinct, modern weights. |
| **Heading leading** | `height: 1.5` on every style, headings included | 1.25 headings · 1.35 titles · 1.5 body | Body leading applied to large type reads loose and wastes vertical space — which matters on a 411 dp Android screen. Tighter headings also *reduce* overflow pressure. |
| **Heading tracking** | none | `-0.2` on `headlineLarge` | Large bold type needs slight negative tracking to avoid looking gappy. |
| **Error colour** | `#FF0000` in both themes | `#D92D20` light · `#F97066` dark | Pure red **failed WCAG AA**: 3.81:1 on the light scaffold and 4.33:1 on the dark one. The replacements measure 4.59:1 and 6.17:1. Pure red on dark also fringes badly. |
| **Input focus state** | none at all | Animated 150 ms focus ring — border thickens 0.5 → 1.5 px and shifts to the focus token | A text field with no focus affordance is a genuine usability defect, not a stylistic one. |
| **Password toggle** | bare `GestureDetector` + `Icon` | `IconButton` with a tooltip | Gains a 48 dp target, a ripple, and a screen-reader label. |
| **Touch targets** | 45 px inputs | 48 dp (`Dimens.minTapTarget`) | Material's accessible minimum. |
| **Snackbars** | hardcoded `Colors.white` / `Colors.red` / `Colors.green` | themed surface, semantic accent, rounded, inset | A white snackbar in dark mode was jarring and off-brand. |
| **Cards & dialogs** | styled ad hoc per call site | `cardTheme` + `dialogTheme` | `Card` appears in 36 files and `AlertDialog` in 7; both now inherit radius, surface and type. |
| **AppBar** | default M3 tint and scroll elevation | `surfaceTintColor: transparent`, `scrolledUnderElevation: 0` | M3's purple-ish surface tint was fighting the teal brand on scroll. |
| **Ripples** | default grey | brand teal at 8 % / 4 % | Grey ripples on branded surfaces read as mud. |

### 14.3 What deliberately did *not* change

- **Every brand colour value**, including the chart palette.
- **Type sizes** and the semantic slot → size mapping, since the slot names are used across all
  115 Dart files and remapping them would be a redesign, not a modernization.
- **Layout structure and information architecture** — no screen was re-composed for aesthetics.
- **Iconography and imagery.**
- An `inputDecorationTheme` was considered and **rejected**: the custom input widgets fully
  override `InputDecoration`, so it would have been dead configuration.

### 14.4 Side benefit: duplication removed

The modernization doubled as a de-duplication pass, which `additional.md` also asked for:

- `text_theme.dart` held two near-identical 60-line blocks differing only by colour class; they
  now share one factory (178 → 135 lines).
- `theme.dart` held two near-identical `ThemeData` blocks; they now share one builder.
- `InputField` and `InputFieldWithIcon` duplicated the same bordered chrome; it is now
  `InputFieldShell`, which also owns the new focus behaviour so neither caller needs a `FocusNode`.
- Making `Dimens` `const` let the analyzer prove **501** constructor invocations could be `const`,
  all of which were applied — a real rebuild-cost reduction.

### 14.5 Verification

Verified on device, in dark mode, with `logcat` clean of layout errors: softer radii on cards,
buttons and the segmented control; tighter heading blocks; the exit dialog picking up the themed
surface and 16 px radius. The light theme was exercised earlier in the engagement. No overflow or
layout exception appeared on any screen after the change.

---

## 15. Outstanding Issues and Blockers

### 15.1 Blocked on the client or the backend

| # | Item | Severity | Who |
|---|---|---|---|
| 1 | **No release keystore.** Release builds are signed with the debug key; Google Play will reject the artifact. No `key.properties` or keystore exists in the repository. | **Critical** | Client — signing material |
| 2 | **Registration and password reset are dead** because the SMTP server is down, so no verification mail is sent. | **Critical** | Backend |
| 3 | **`version_code` is `null` on the iOS version endpoint**, so the iOS update gate can never fire. | High | Backend |
| 4 | **404 is used as an empty-state signal**, and `data` carries a string where the schema promises a list. The client now tolerates this, but it remains a contract defect. | High | Backend |
| 5 | **No staging environment.** Debug builds point at production; the debug/release URL switch in the code is a no-op because both branches hold the same host. | High | Client |
| 6 | **No `PrivacyInfo.xcprivacy`,** and ad-tracking frameworks are linked without an ATT prompt. | High | Client — App Store review risk |
| 7 | **Firebase Crashlytics Gradle plugin absent** on Android, so release builds upload no native symbols. | Medium | Client |
| 8 | Push notification delivery unproven — see §12.6. | Medium | Client — needs a real device |
| 9 | **`minSdk` rose 23 → 24**, so Android 6.0 devices can no longer install the app. Forced by six transitive plugins; see §5.1. | Medium | Client — confirm device reach in the Play Console before release |

### 15.2 Engineering backlog (safe to do, out of scope here)

| # | Item | Severity |
|---|---|---|
| 1 | Session token still in plaintext `SharedPreferences`; migration to encrypted storage needs a both-platform verification pass (§11.1) | High |
| 2 | 26 `use_build_context_synchronously` warnings — `BuildContext` used across an `await` | Medium |
| 3 | 35 undisposed `TextEditingController`s | Medium |
| 4 | 10 `must_be_immutable` widgets holding mutable fields | Medium |
| 5 | `healthScoreItem` is append-only and read via `.first`, so a refresh never takes effect | Medium |
| 6 | `GET /dashboard` is still called from inside `build()` behind a one-shot flag; the crash it caused is fixed, but the lifecycle is still wrong | Medium |
| 7 | Image cache and WebView checkout cookies are not cleared on logout | Medium — privacy |
| 8 | Follow-up module completion never refreshes the module list | Medium |
| 9 | Duplicated helpers: `openAppInAppStore` ×3, `_launchUrl` ×3, `_logoutUser` ×3, country picker ×2 | Low |
| 10 | 19 unused `*ToJson` serializers | Low |
| 11 | 12 `constant_identifier_names` / 5 `non_constant_identifier_names` | Low |
| 12 | `MainActivity.kt` sits in `com/genofax/genofax_flutter/` while its package is `com.genofax.ios.app` | Low |
| 13 | `flutter_lints` is pinned at 2.0.3; 6.x would surface more | Low |
| 14 | `flutter_html` is pinned with `html: 0.15.6`; the package is effectively unmaintained and should be replaced | Medium |
| 16 | Re-enable R8 for release with a validated keep-rule set, then regression-test every reflection-using plugin (Firebase, `mobile_scanner`, `flutter_local_notifications`). Disabling it costs APK size and start-up optimisation | Medium |
| 15 | `package:flutter/material.dart` → `package:material_ui/material_ui.dart` (75 advisories) | Informational |

### 15.3 iOS forward-compatibility warnings surfaced by the build

| Item | Impact |
|---|---|
| **UIScene lifecycle support will soon be required.** `Info.plist` has no `UIApplicationSceneManifest`. | Will stop launching on a future iOS release |
| **Swift Package Manager is disabled**, and `flutter_local_notifications` does not support it. | Will become a hard error in a future Flutter release |

---

## 16. Final Assessment and Recommendations

### 16.1 Immediate actions — release blockers

1. **Supply the Android signing keystore** and a `key.properties`, then wire a real `release`
   signing config. Until then no shippable Android artifact exists. *(Client)*
2. **Restore the SMTP server.** Registration and password reset are the top of the funnel and both
   are currently dead. *(Backend)*
3. **Populate `version_code` on the iOS version endpoint.** *(Backend)*
4. **Add `PrivacyInfo.xcprivacy`** and either present an ATT prompt or unlink the ad-tracking
   frameworks, before the next App Store submission. *(Client)*
5. **Run one pass on physical hardware** — an iOS device and a mid-range Android phone — to close
   out push delivery and biometrics, the two areas an emulator cannot prove.

### 16.2 Recommended follow-ups

1. **Migrate the session token to encrypted storage** (`flutter_secure_storage` / Keychain /
   EncryptedSharedPreferences) with a read-once-and-delete migration, verified by a live login on
   both platforms before release.
2. **Stand up a staging environment** and make the debug/release URL switch meaningful.
3. **Add the Crashlytics Gradle plugin** so Android release builds upload native symbols.
4. **Refactor the controller lifecycle** — move fetches to `onInit`/`onReady` and out of `build()`
   entirely. The build-phase guard added here is a correct safety net, not a substitute.
5. **Adopt a shared `http.Client`** for connection reuse.
6. **Dispose the 35 `TextEditingController`s** and clear the image cache on logout.
7. **Replace `flutter_html`.** It is unmaintained and is already forcing a transitive pin.
8. **Raise `flutter_lints` to 6.x** and clear the fallout in a dedicated pass.

### 16.3 Release readiness

| Question | Answer |
|---|---|
| Does Android build? | **Yes** — it could not before this engagement. |
| Does iOS build? | **Yes**, and it was not regressed by the dependency work. |
| Is Android shippable to Play? | **No** — debug-signed. This is the one true blocker, and it needs client material, not code. |
| Is iOS shippable to the App Store? | **No** — missing `PrivacyInfo.xcprivacy` and an ATT story. |
| Is the app usable? | **Yes.** The crash-and-spinner class of failure that made Android unusable for report-less accounts is fixed and verified on device. |

**Assessment.** The reported symptom was "iOS works, Android is broken". The root cause was more
fundamental than layout: **the Android target had not been buildable since the Flutter 3.50
toolchain change**, so its UI had gone unverified for the entire period in which the defects
accumulated. Behind that sat a second, platform-neutral problem — a data layer with no error
handling, no timeouts, and no status checking — which turned the backend's ordinary "no data yet"
404 into a permanent spinner for every new user.

Both are now fixed, and both fixes were confirmed against the live backend on a running device.
What remains is predominantly **not** engineering work: a keystore, an SMTP server, a privacy
manifest, and one pass on physical hardware. The engineering backlog in §15.2 is real but is
maintenance, not repair.
