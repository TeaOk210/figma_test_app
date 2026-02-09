import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import 'package:figma_test_app/common/helpers/router/router.dart';

enum AppTab { page1, page2 }

class BottomNav extends StatelessWidget {
  const BottomNav({
    super.key,
    required this.activeTab,
  });

  final AppTab activeTab;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _NavButton(
            label: 'Page1',
            isActive: activeTab == AppTab.page1,
            onPressed: () => _handleTap(context, AppTab.page1),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _NavButton(
            label: 'Page2',
            isActive: activeTab == AppTab.page2,
            onPressed: () => _handleTap(context, AppTab.page2),
          ),
        ),
      ],
    );
  }

  void _handleTap(BuildContext context, AppTab tab) {
    if (tab == activeTab) return;
    final router = context.router;
    switch (tab) {
      case AppTab.page1:
        router.replaceAll([const Page1Route()]);
        break;
      case AppTab.page2:
        router.replaceAll([const Page2Route()]);
        break;
    }
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({
    required this.label,
    required this.isActive,
    required this.onPressed,
  });

  final String label;
  final bool isActive;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final bgColor = isActive
        ? colorScheme.primary
        : colorScheme.surfaceContainerHighest;
    final fgColor =
        isActive ? colorScheme.onPrimary : colorScheme.onSurface;

    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14),
        backgroundColor: bgColor,
        foregroundColor: fgColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Text(
        label,
        style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
      ),
    );
  }
}
