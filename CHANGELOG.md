## Unreleased

* **Example app rework (web smoothness)**: Rebuilt the catalog around a lazy, composable section architecture so route changes no longer block the UI thread.
    * **Lazy routes**: Every showcase page is now a `StatelessWidget` that composes `const` sections through `ShowcasePage` → `SliverList`, so off-screen sections are never built or laid out on open (`example/lib/showcase/`).
    * **Isolated playground state**: Interactive state moved out of the page widgets into dedicated `StatefulWidget` sections, so dragging a slider or typing a label no longer rebuilds the static galleries.
    * **Data-driven catalog**: Route metadata (`CatalogEntry`), the zero-configuration provider grid (`CatalogProvider`), and the catalog cards are now declarative tables in `example/lib/catalog/` instead of ~500 lines of hand-built widgets.
    * **Cheaper route transition**: Adopted `FadeForwardsPageTransitionsBuilder` instead of the default zoom transition, which snapshots the outgoing page on web.
    * **No emoji font fetch on navigation**: Removed the decorative flag emoji from the regional champion labels; the web engine was downloading ~700 KB of `NotoColorEmoji` the first time a champion page opened.
    * **Narrow-viewport fixes**: Section headers and playground dropdowns now flex/ellipsize instead of overflowing on mobile widths, covered by new layout tests (`example/test/showcase_architecture_test.dart`).

## 0.3.0

* **New `VippsButton` (Norway & Nordics)**: Added official Vipps payment button (`VippsButton`, `VippsColor`, `VippsShape`, `VippsAssets`, and `PayButtonFonts.vipps`) supporting `orange`, `white`, and `black` variants — bringing the library to 19 payment buttons.
* **Pre-compiled `.vec` vector assets (`vector_graphics`)**: Migrated all 19 payment button logos from runtime `flutter_svg` XML parsing to pre-compiled `.vec` binary payloads rendered via `VectorGraphic`.
    * **Tree-shakeable & synchronous loading**: Added internal `VecBytesLoader` (`lib/src/base/pay_button_vector.dart`) with decoded byte caching and `SynchronousFuture<ByteData>` resolution, storing each provider logo as a `static const VecBytesLoader` so unused payment providers are tree-shaken out of compiled app bundles.
    * **Lighter runtime dependency footprint**: Replaced `flutter_svg` with `vector_graphics: ^1.1.18` in `dependencies` (and `vector_graphics_compiler: ^1.1.18` in `dev_dependencies`), removing `flutter_svg`, `xml`, and `petitparser` from consumer apps.
* **Rendering performance**: Added `RepaintBoundary` isolation in `PayButton` to keep vector logos from repainting during hover and press overlay animations.
* **Example app & tooling**: Upgraded the live web catalog to Wasm (`flutter build web --wasm`) with an updated pill catalog preview, added a standalone `.vec` compiler CLI (`tool/compile_vec_assets.dart`, excluded from pub.dev tarballs via `.pubignore`), and migrated `example/android` to AGP 9 built-in Kotlin.

## 0.2.0

* **Material-free architecture**: Migrated the entire library from the deprecated `package:flutter/material.dart` to pure `package:flutter/widgets.dart`, keeping broad Flutter SDK support (`>=3.27.0`) while achieving full compatibility with Flutter 3.50+ (`material_ui`), `CupertinoApp`, and `WidgetsApp`.
* **New `PayButton` customization & accessibility options** (forwarded across all 18 payment buttons):
    * `padding`: Sensible default horizontal inner padding (`12dp` medium/full, `4dp` compact) with custom override support so labels never touch button edges.
    * `brightness`: Explicit light/dark brightness override (falls back to `MediaQuery.maybePlatformBrightnessOf(context)` instead of Material `Theme`).
    * `focusNode`, `autofocus`, and `mouseCursor`: Full desktop/web pointer cursor and keyboard focus support, including `Space` / `Enter` activation.
    * `loadingIndicator`: Optional custom widget replacing the new Material-free `PayButtonLoadingIndicator`.
    * Added `liveRegion` semantics while `isLoading` is `true`.
* **Internal cleanup**: Deduplicated `PayPalPayLaterButton` full-layout rendering via `PayButton.buildFullLogo`.
* **Documentation & pub.dev metadata**: Fixed all `dart doc` unresolved reference warnings, documented 100% of public constructors, added `screenshots` to `pubspec.yaml`, and updated `README.md` with dynamic badges.

## 0.1.0

* Initial release of `pay_buttons`.
* Available pay buttons:
    * PayPal & PayPal Pay Later
    * Klarna
    * Afterpay / Clearpay
    * Wero
    * iDEAL | Wero
    * BLIK
    * TWINT
    * Bancontact
    * Bizum
    * Pix
    * Boleto Bancário
    * OXXO
    * Alipay
    * WeChat Pay
    * PayNow
    * PromptPay
    * UPI
* Responsive layouts, custom fonts, typography fallback support, and full accessibility semantics.
* Precomputed static vector assets for zero runtime allocation and fast SVG cache key equality.
* Automatic dark mode adaptation with dynamic brightness color resolution.
* Screen reader accessibility semantics with duplicate announcement protection.
