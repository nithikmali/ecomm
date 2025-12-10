import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AdminShell extends StatelessWidget {
  final Widget child;
  final String currentPath;

  const AdminShell({super.key, required this.child, required this.currentPath});

  int _getIndexFromPath(String path) {
    switch (path) {
      case '/admin/dashboard':
        return 0;
      case '/admin/products':
        return 1;
      default:
        return 0;
    }
  }

  String _getPathFromIndex(int index) {
    switch (index) {
      case 0:
        return '/admin/dashboard';
      case 1:
        return '/admin/products';
      default:
        return '/admin/dashboard';
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = _getIndexFromPath(currentPath);

    // if (screenWidth < 800) {
    //   // Mobile & Tablet: Bottom Navigation
    //   return Scaffold(
    //     body: child,
    //     bottomNavigationBar: BottomNavigationBar(
    //       currentIndex: currentIndex,
    //       onTap: (index) {
    //         final path = _getPathFromIndex(index);
    //         if (path != currentPath) {
    //           context.go(path);
    //         }
    //       },
    //       items: const [
    //         BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
    //         BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Cart"),
    //         BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
    //       ],
    //     ),
    //   );
    // } else {
      // Desktop & 4K: Sidebar
      return Scaffold(
        appBar: AppBar(
          title: Text('Admin Dashboard'),
        ),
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
                NavigationRailDestination(icon: Icon(Icons.home), label: Text("Dashboard")),
                NavigationRailDestination(icon: Icon(Icons.shopping_cart), label: Text("Products")),
              ],
            ),
            Expanded(child: child),
          ],
        ),
      );
    }
  }
// }
