import 'package:flutter/material.dart';
import 'package:birrly/core/l10n/app_strings.dart';
import 'package:birrly/app/theme.dart';

class PinnedBottomBar extends StatelessWidget {
  const PinnedBottomBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  static const double height = 64.0;
  static const double horizontalInset = 16.0;
  static const double bottomInset = 16.0;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<BirrlyColors>() ?? BirrlyColors.light;
    final tr = context.tr;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        horizontalInset,
        0,
        horizontalInset,
        bottomInset + bottomPadding,
      ),
      child: SizedBox(
        height: height,
        child: Container(
          decoration: BoxDecoration(
            color: colors.navSurface,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: colors.navRim, width: 1),
          ),
          child: Row(
            children: [
              _buildTab(context, 0, Icons.grid_view_outlined, tr.navHome, colors, isDark),
              _buildTab(context, 1, Icons.receipt_long_outlined, tr.navActivity, colors, isDark),
              _buildTab(context, 2, Icons.track_changes, tr.navGoals, colors, isDark),
              _buildTab(context, 3, Icons.insights_outlined, tr.navInsights, colors, isDark),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTab(
    BuildContext context,
    int index,
    IconData icon,
    String label,
    BirrlyColors colors,
    bool isDark,
  ) {
    final isActive = currentIndex == index;
    final color = isActive ? colors.navActive : colors.navInactive;

    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(999),
          onTap: () => onTap(index),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 20, color: color),
              const SizedBox(height: 2),
              Text(
                label,
                style: TextStyle(
                  color: color,
                  fontSize: 10,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                  fontFamily: 'Poppins',
                ),
              ),
              if (isActive && !isDark) ...[
                const SizedBox(height: 2),
                Container(
                  width: 4,
                  height: 4,
                  decoration: BoxDecoration(
                    color: colors.pine,
                    shape: BoxShape.circle,
                  ),
                ),
              ] else
                const SizedBox(height: 6),
            ],
          ),
        ),
      ),
    );
  }
}
