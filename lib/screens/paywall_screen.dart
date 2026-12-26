import 'package:adapty_flutter/adapty_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../providers/subscription_provider.dart';
import '../services/subscription_service.dart';
import '../theme/app_colors.dart';
import '../widgets/app_background.dart';
import '../widgets/bank_card.dart';
import '../widgets/gradient_button.dart';
import '../widgets/zpayr_logo.dart';

/// zpayr Pro upsell. Removes the free plan's 3-codes-a-day limit.
///
/// Products are fetched live from Adapty if configured; until you set a
/// real API key in `adapty_config.dart` and create products in the Adapty
/// dashboard, this screen falls back to a static explanation instead of a
/// broken purchase button.
class PaywallScreen extends StatefulWidget {
  const PaywallScreen({super.key});

  @override
  State<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends State<PaywallScreen> {
  List<AdaptyPaywallProduct> _products = const [];
  bool _loadingProducts = true;
  String? _purchasingId;

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    final service = SubscriptionService.instance;
    final paywall = await service.getPaywall();
    final products = paywall == null
        ? const <AdaptyPaywallProduct>[]
        : await service.getPaywallProducts(paywall);
    if (!mounted) return;
    setState(() {
      _products = products;
      _loadingProducts = false;
    });
  }

  Future<void> _buy(AdaptyPaywallProduct product) async {
    final l10n = AppLocalizations.of(context);
    setState(() => _purchasingId = product.vendorProductId);
    final subscription = context.read<SubscriptionProvider>();
    await subscription.restore();
    final unlocked =
        subscription.isPro ||
        await SubscriptionService.instance.purchase(product);
    if (!mounted) return;
    setState(() => _purchasingId = null);
    if (unlocked) {
      Navigator.of(context).pop();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.paywallPurchaseDidNotComplete)),
      );
    }
  }

  Future<void> _restore() async {
    final l10n = AppLocalizations.of(context);
    final restored = await context.read<SubscriptionProvider>().restore();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          restored ? l10n.settingsProRestored : l10n.settingsNoSubscriptionFound,
        ),
      ),
    );
    if (restored) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isPro = context.watch<SubscriptionProvider>().isPro;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.paywallTitle)),
      body: AppBackground(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
            children: [
              Center(
                child: Container(
                  width: 132,
                  height: 132,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        AppColors.secondary.withValues(alpha: 0.22),
                        Colors.transparent,
                      ],
                    ),
                  ),
                  child: const Center(child: ZpayrMark(size: 64)),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                isPro ? l10n.paywallOnProTitle : l10n.paywallUnlimitedTitle,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              Text(
                isPro ? l10n.paywallOnProBody : l10n.paywallFreePlanBody,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(color: AppColors.textSecondaryFor(context)),
              ),
              const SizedBox(height: 28),
              _BenefitRow(
                icon: Icons.all_inclusive_rounded,
                text: l10n.paywallBenefitUnlimited,
              ),
              _BenefitRow(
                icon: Icons.flash_on_rounded,
                text: l10n.paywallBenefitNoWaiting,
              ),
              _BenefitRow(
                icon: Icons.support_agent_rounded,
                text: l10n.paywallBenefitSupport,
              ),
              const SizedBox(height: 28),
              if (!isPro) ...[
                if (_loadingProducts)
                  const Center(child: CircularProgressIndicator())
                else if (_products.isEmpty)
                  BankCard(
                    child: Text(
                      l10n.paywallPricingNotConfigured,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondaryFor(context),
                      ),
                    ),
                  )
                else
                  ...List.generate(_products.length, (i) {
                    final product = _products[i];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: GradientButton(
                        label:
                            '${product.localizedTitle} · ${product.price.localizedString ?? ''}',
                        loading: _purchasingId == product.vendorProductId,
                        onPressed: _purchasingId == null
                            ? () => _buy(product)
                            : null,
                      ),
                    );
                  }),
                const SizedBox(height: 12),
                Center(
                  child: TextButton(
                    onPressed: _restore,
                    child: Text(l10n.paywallRestorePurchases),
                  ),
                ),
              ],
              const SizedBox(height: 8),
              Text(
                l10n.paywallSubscriptionExplanation,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: AppColors.textMutedFor(context)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BenefitRow extends StatelessWidget {
  const _BenefitRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.secondary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppColors.secondary, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(text, style: Theme.of(context).textTheme.bodyMedium),
          ),
        ],
      ),
    );
  }
}
