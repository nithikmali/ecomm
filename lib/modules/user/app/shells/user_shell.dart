import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../router/user_nav_config.dart';


class UserShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const UserShell({
    super.key,
    required this.navigationShell,
  });

  @override
  Widget build(BuildContext context) {
    final breakpoint = ResponsiveBreakpoints.of(context);

    if (breakpoint.isMobile || breakpoint.isTablet) {
      return _buildMobileLayout(context);
    } else {
      return _buildDesktopLayout(context);
    }
  }

  Widget _buildMobileLayout(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: navigationShell.goBranch,
        destinations: UserNavConfig.navItems
            .map((item) => NavigationDestination(
          icon: Icon(item.icon),
          selectedIcon: Icon(item.selectedIcon),
          label: item.label,
        ))
            .toList(),
      ),
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    final breakpoint = ResponsiveBreakpoints.of(context);
    final isLargeScreen = breakpoint.largerThan(DESKTOP);
    final railWidth = isLargeScreen ? 100.0 : 80.0;

    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: navigationShell.currentIndex,
            onDestinationSelected: navigationShell.goBranch,
            labelType: isLargeScreen
                ? NavigationRailLabelType.all
                : NavigationRailLabelType.selected,
            minWidth: railWidth,
            destinations: UserNavConfig.navItems
                .map((item) => NavigationRailDestination(
              icon: Icon(item.icon),
              selectedIcon: Icon(item.selectedIcon),
              label: Text(item.label),
            ))
                .toList(),
          ),
          const VerticalDivider(thickness: 1, width: 1),
          Expanded(
            child: MaxWidthBox(
              maxWidth: isLargeScreen ? 1920 : double.infinity,
              child: navigationShell,
            ),
          ),
        ],
      ),
    );
  }
}