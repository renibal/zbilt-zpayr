import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../theme/app_colors.dart';
import '../widgets/app_bottom_nav.dart';
import 'home_screen.dart';
import 'payment_sheet.dart';
import 'settings_screen.dart';

/// Hosts the bottom-nav tabs (Übersicht / Mehr) plus a docked floating scan
/// button (Flutter's standard [FloatingActionButtonLocation.centerDocked] +
/// notched [AppBottomNav]), which opens [PaymentSheet] directly rather than
/// switching tabs.
///
/// A "Kunden" tab (`customers_screen.dart`) exists in the codebase but is
/// intentionally not wired in here yet — zpayr has no customer data model,
/// so the tab is hidden until that's actually built rather than shipped as
/// a permanent placeholder. There used to be a separate "Transaktionen" tab
/// too; it was merged into Übersicht (`home_screen.dart`) since both were
/// just showing the same local receipt log at different lengths.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;
  final GlobalKey _scanKey = GlobalKey();

  static const _tabs = [HomeScreen(), SettingsScreen()];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: IndexedStack(index: _index, children: _tabs),
      floatingActionButton: FloatingActionButton(
        key: _scanKey,
        tooltip: l10n.homeNewPaymentCode,
        backgroundColor: AppColors.secondary,
        foregroundColor: Colors.white,
        elevation: 2,
        onPressed: () => PaymentSheet.open(context, _scanKey),
        child: const Icon(Icons.qr_code_scanner_rounded),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: AppBottomNav(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: [
          AppBottomNavItem(icon: Icons.home_rounded, label: l10n.navOverview),
          AppBottomNavItem(icon: Icons.more_horiz_rounded, label: l10n.navMore),
        ],
      ),
    );
  }
}
