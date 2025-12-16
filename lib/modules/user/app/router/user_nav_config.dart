import 'package:flutter/material.dart';

class UserNavConfig {
  static final List<NavItem> navItems = [
    NavItem(
      label: 'Home',
      icon: Icons.home_outlined,
      selectedIcon: Icons.home,
    ),
    NavItem(
      label: 'Cart',
      icon: Icons.shopping_cart_outlined,
      selectedIcon: Icons.shopping_cart,
    ),
    NavItem(
      label: 'Products',
      icon: Icons.inventory_2_outlined,
      selectedIcon: Icons.inventory_2,
    ),
  ];
}

class NavItem {
  final String label;
  final IconData icon;
  final IconData selectedIcon;

  NavItem({
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });
}