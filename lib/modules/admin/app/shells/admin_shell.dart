import 'package:ecomm/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:responsive_framework/responsive_framework.dart';

import '../../../user/app/router/user_router.dart';
import '../router/admin_nav_config.dart';

class AdminShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const AdminShell({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    final breakpoint = ResponsiveBreakpoints.of(context);
    final isLargeScreen = breakpoint.largerThan(DESKTOP);

    return _DesktopAdminShell(
      navigationShell: navigationShell,
      isLargeScreen: isLargeScreen,
    );
  }
}

class _DesktopAdminShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;
  final bool isLargeScreen;

  const _DesktopAdminShell({
    required this.navigationShell,
    required this.isLargeScreen,
  });

  @override
  Widget build(BuildContext context) {
    final currentIndex = navigationShell.currentIndex;
    final railWidth = isLargeScreen ? 240.0 : 200.0;

    return Scaffold(
      body: Row(
        children: [
          // Sidebar Navigation
          Container(
            width: railWidth,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              border: Border(
                right: BorderSide(
                  color: Theme.of(context).dividerColor,
                  width: 1,
                ),
              ),
            ),
            child: Column(
              children: [
                // Header
                Container(
                  height: 64,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  alignment: Alignment.centerLeft,
                  child: Row(
                    children: [
                      Icon(
                        Icons.admin_panel_settings,
                        size: isLargeScreen ? 32 : 28,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      if (isLargeScreen) ...[
                        const SizedBox(width: 12),
                        Text(
                          'Admin Panel',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const Divider(height: 1),

                // Navigation Items
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: AdminNavConfig.navItems.length,
                    itemBuilder: (context, index) {
                      final item = AdminNavConfig.navItems[index];
                      final isSelected = index == currentIndex;

                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        child: ListTile(
                          selected: isSelected,
                          leading: Icon(
                            isSelected ? item.selectedIcon : item.icon,
                          ),
                          title: Text(item.label),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          onTap: () => navigationShell.goBranch(index),
                        ),
                      );
                    },
                  ),
                ),

                // Footer/Logout
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.logout),
                  title: const Text('Exit Admin'),
                  onTap: ()  {
                    context.read<AuthBloc>().add( ResetLoginStateEvent());
                  },
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),

          // Main Content Area
          Expanded(
            child: Column(
              children: [
                // Top App Bar
                Container(
                  height: 64,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    border: Border(
                      bottom: BorderSide(
                        color: Theme.of(context).dividerColor,
                        width: 1,
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      Text(
                        _getTitleForIndex(currentIndex),
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const Spacer(),
                      // Add search, notifications, profile menu etc.
                      IconButton(
                        icon: const Icon(Icons.search),
                        onPressed: () {},
                        tooltip: 'Search',
                      ),
                      IconButton(
                        icon: const Icon(Icons.notifications_outlined),
                        onPressed: () {},
                        tooltip: 'Notifications',
                      ),
                      const SizedBox(width: 8),
                      PopupMenuButton<String>(
                        child: const CircleAvatar(
                          child: Icon(Icons.person),
                        ),
                        itemBuilder: (context) => <PopupMenuEntry<String>>[
                          const PopupMenuItem<String>(
                            value: 'profile',
                            child: ListTile(
                              leading: Icon(Icons.person),
                              title: Text('Profile'),
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                          const PopupMenuItem<String>(
                            value: 'settings',
                            child: ListTile(
                              leading: Icon(Icons.settings),
                              title: Text('Settings'),
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                          const PopupMenuDivider(),
                          const PopupMenuItem<String>(
                            value: 'logout',
                            child: ListTile(
                              leading: Icon(Icons.logout),
                              title: Text('Logout'),
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                        ],
                        onSelected: (value) {
                          if (value == 'logout') {
                            context.goNamed(UserRoutes.home);
                          }
                        },
                      ),
                    ],
                  ),
                ),

                // Content with max width constraint
                Expanded(
                  child: MaxWidthBox(
                    maxWidth: isLargeScreen ? 1600 : double.infinity,
                    child: navigationShell,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getTitleForIndex(int index) {
    if (index >= 0 && index < AdminNavConfig.navItems.length) {
      return AdminNavConfig.navItems[index].label;
    }
    return 'Dashboard';
  }
}