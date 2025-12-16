import 'package:flutter/material.dart';

import 'admin_router.dart';
class AdminNavConfig {
  static final List<AdminNavItem> navItems = [
    AdminNavItem(
      routeName: AdminRoutes.dashboard,
      label: 'Dashboard',
      icon: Icons.dashboard_outlined,
      selectedIcon: Icons.dashboard,
    ),
    AdminNavItem(
      routeName: AdminRoutes.products,
      label: 'Products',
      icon: Icons.inventory_outlined,
      selectedIcon: Icons.inventory,
    ),
    AdminNavItem(
      routeName: AdminRoutes.users,
      label: 'Users',
      icon: Icons.inventory_outlined,
      selectedIcon: Icons.inventory,
    ),
  ];
}

class AdminNavItem {
  final String routeName;
  final String label;
  final IconData icon;
  final IconData selectedIcon;

  AdminNavItem({
    required this.routeName,
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });
}