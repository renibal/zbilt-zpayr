/// Adapty.io credentials for the zpayr paywall.
///
/// Replace [kAdaptyApiKey] with the public SDK key from your own Adapty
/// project (https://app.adapty.io -> App settings -> General). The
/// placement/access-level ids must match what you configure in the Adapty
/// dashboard:
///   - [kAdaptyPlacementId]: the placement id for the zpayr paywall.
///   - [kAdaptyProAccessLevel]: the access level id granted by the Pro
///     product(s) (Paywalls -> Access levels).
///
/// IMPORTANT — read before wiring up real products: Apple/Google in-app
/// purchases only support fixed-price consumables or subscriptions, not
/// arbitrary metered pricing. "5 cents per generated code, billed daily" as
/// described for zpayr's paid tier is a *usage-based* price, which the app
/// stores' IAP systems don't offer directly. Two ways to actually ship that:
///   1. Sell a fixed-price subscription for "unlimited generations" instead
///      (what this scaffold implements: [kAdaptyProAccessLevel] just
///      unlocks unlimited use, no per-code metering).
///   2. Keep metered billing, but bill outside the mobile stores — e.g. a
///      companion web dashboard using Stripe's metered billing, with the
///      app authenticating against your own backend instead of Adapty.
///      [UsageLimiterService] already logs every generation locally with a
///      timestamp/amount, which is the data such a backend would need.
const String kAdaptyApiKey = 'public_live_REPLACE_WITH_YOUR_ADAPTY_KEY';
const String kAdaptyPlacementId = 'zpayr_main_placement';
const String kAdaptyProAccessLevel = 'pro';

/// Whether a real key has been filled in. Update the privacy policy
/// (website/privacy-policy.html, 4.3) before that happens.
final bool kAdaptyConfigured = !kAdaptyApiKey.contains('REPLACE_WITH');
