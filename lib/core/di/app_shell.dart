import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppShell extends StatelessWidget {
  final Widget child;

  const AppShell({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    int getSelectedIndex() {
      final String location = GoRouterState.of(context).matchedLocation;
      if (location.startsWith('/home')) {
        return 0;
      }
      if (location.startsWith('/items')) {
        return 1;
      }
      if (location.startsWith('/notes')) {
        return 2;
      }
      if (location.startsWith('/showcase')) {
        return 3;
      }
      return 0; // Default
    }

    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: getSelectedIndex(),
        onDestinationSelected: (index) {
          switch (index) {
            case 0:
              context.go('/home');
              break;
            case 1:
              context.go('/items');
              break;
            case 2:
              context.go('/notes');
              break;
            case 3:
              context.go('/showcase');
              break;
          }
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.list_alt),
            label: 'Items API',
          ),
          NavigationDestination(
            icon: Icon(Icons.note),
            label: 'Notes DB',
          ),
          NavigationDestination(
            icon: Icon(Icons.widgets),
            label: 'Components',
          ),
        ],
      ),
    );
  }
}
