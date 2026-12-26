import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../theme/app_colors.dart';
import '../widgets/app_background.dart';

/// A placeholder tab. zpayr has no customer/CRM data model today — every
/// payment code is generated on the spot with no account on either side —
/// so this honestly says "not built yet" rather than showing invented data.
class CustomersScreen extends StatelessWidget {
  const CustomersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(l10n.navCustomers),
      ),
      body: AppBackground(
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.people_alt_outlined,
                    size: 40,
                    color: AppColors.textMutedFor(context),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    l10n.customersComingSoonTitle,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    l10n.customersComingSoonSubtitle,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium
                        ?.copyWith(color: AppColors.textSecondaryFor(context)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
