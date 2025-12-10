import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class UserShell extends StatelessWidget {
  final Widget child;
  final String currentPath;

  const UserShell({super.key, required this.child, required this.currentPath});

  int _getIndexFromPath(String path) {
    switch (path) {
      case '/home':
        return 0;
      case '/cart':
        return 1;
      case '/product':
        return 2;
      default:
        return 0;
    }
  }

  String _getPathFromIndex(int index) {
    switch (index) {
      case 0:
        return '/home';
      case 1:
        return '/cart';
      case 2:
        return '/product';
      default:
        return '/home';
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final currentIndex = _getIndexFromPath(currentPath);

    if (screenWidth < 800) {
      // Mobile & Tablet: Bottom Navigation
      return Scaffold(
        body: child,
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: (index) {
            final path = _getPathFromIndex(index);
            if (path != currentPath) {
              context.go(path);
            }
          },
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Cart"),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          ],
        ),
      );
    } else {
      // Desktop & 4K: Sidebar
      return Scaffold(
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: currentIndex,
              onDestinationSelected: (index) {
                final path = _getPathFromIndex(index);
                if (path != currentPath) {
                  context.go(path);
                }
              },
              labelType: NavigationRailLabelType.all,
              destinations: const [
                NavigationRailDestination(icon: Icon(Icons.home), label: Text("Home")),
                NavigationRailDestination(icon: Icon(Icons.shopping_cart), label: Text("Cart")),
                NavigationRailDestination(icon: Icon(Icons.person), label: Text("Profile")),
              ],
            ),
            Expanded(child: child),
          ],
        ),
      );
    }
  }
}
