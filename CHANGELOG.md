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
