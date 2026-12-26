import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// The app's bottom navigation: a [BottomAppBar] with a notch carved out
/// for [MainShell]'s docked [FloatingActionButton] (the QR scan action) —
/// Flutter's standard "floating center button" pattern, rather than a
/// hand-positioned overlay, so the notch/button stay correctly aligned by
/// construction instead of by manually splitting the row in half.
class AppBottomNav extends StatelessWidget {
  const AppBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<AppBottomNavItem> items;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final barColor = isDark ? AppColors.surface : AppColors.surfaceLightTheme;

    final left = items.sublist(0, (items.length / 2).ceil());
    final right = items.sublist((items.length / 2).ceil());

    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      color: barColor,
      surfaceTintColor: Colors.transparent,
      // Same explicit elevation + shadowColor pairing as the app bar
      // (lib/theme/app_theme.dart's AppBarTheme): Material 3's default
      // elevation look is a colored surface-tint overlay, not a visible
      // drop shadow, so both need to be set to actually see one — here
      // cast upward, separating the bar from the content above it.
      elevation: 8,
      shadowColor: Colors.black.withValues(alpha: isDark ? 0.4 : 0.18),
      height: 64,
      padding: EdgeInsets.zero,
      child: Row(
        // Each side is its own Expanded (so left/right always split the bar
        // exactly 50/50 and the notch stays centered, regardless of how
        // many items end up on each side), with items evenly spaced
        // *within* that half rather than each stretched to fill it.
        children: [
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                for (final item in left)
                  _NavTile(
                    item: item,
                    selected: items.indexOf(item) == currentIndex,
                    onTap: () => onTap(items.indexOf(item)),
                  ),
              ],
            ),
          ),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                for (final item in right)
                  _NavTile(
                    item: item,
                    selected: items.indexOf(item) == currentIndex,
                    onTap: () => onTap(items.indexOf(item)),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class AppBottomNavItem {
  const AppBottomNavItem({required this.icon, required this.label});
  final IconData icon;
  final String label;
}

class _NavTile extends StatelessWidget {
  const _NavTile({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final AppBottomNavItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected
        ? AppColors.secondary
        : AppColors.textMutedFor(context);
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(item.icon, size: 22, color: color),
          const SizedBox(height: 2),
          Text(
            item.label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: color,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
