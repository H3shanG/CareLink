import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../routes/route_names.dart';

final GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

/// Holds the name of the route currently on top.
final ValueNotifier<String?> currentRouteName = ValueNotifier<String?>(null);

class NavRouteObserver extends NavigatorObserver {
  void _update(Route<dynamic>? route) {
    // Defer so we never notify listeners during a build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      currentRouteName.value = route?.settings.name;
    });
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      _update(route);

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      _update(previousRoute);

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) =>
      _update(newRoute);

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      _update(previousRoute);
}

class AppShell extends StatefulWidget {
  final Widget child;

  const AppShell({super.key, required this.child});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;
  final bool _isChild = false;

  // Routes where the global navigation bar must be hidden
  static final Set<String?> _hidden = {
    RouteNames.splash,
    RouteNames.onboarding,
    RouteNames.login,
    RouteNames.register,
    RouteNames.roleSelection,
    RouteNames.journeySelection,
    RouteNames.forgotPassword,
  };

  void _go(int i) {
    final nav = appNavigatorKey.currentState;
    if (nav == null) return;

    setState(() => _index = i);

    switch (i) {
      case 0:
        nav.pushNamedAndRemoveUntil(
          _isChild ? RouteNames.childHome : RouteNames.adultHome,
          (route) => false,
        );
        break;

      case 1:
        nav.pushNamed(
          _isChild ? RouteNames.childMyRequests : RouteNames.myRequests,
        );
        break;

      case 2:
        nav.pushNamed(RouteNames.messages);
        break;

      case 3:
        nav.pushNamed(RouteNames.profile);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final keyboardOpen = MediaQuery.of(context).viewInsets.bottom > 0;

    return Column(
      children: [
        Expanded(child: widget.child),

        ValueListenableBuilder<String?>(
          valueListenable: currentRouteName,
          builder: (context, name, _) {
            // Hide global navigation bar on Child Home Screen
            if (_hidden.contains(name) ||
                name == RouteNames.childHome ||
                keyboardOpen) {
              return const SizedBox.shrink();
            }

            return Material(
              child: SizedBox(
                height: kBottomNavigationBarHeight +
                    MediaQuery.of(context).padding.bottom,
                child: Overlay(
                  initialEntries: [
                    OverlayEntry(
                      builder: (context) => BottomNavigationBar(
                        currentIndex: _index,
                        onTap: _go,
                        type: BottomNavigationBarType.fixed,
                        selectedItemColor: AppColors.primary,
                        unselectedItemColor: AppColors.textSecondary,
                        selectedFontSize: 11,
                        unselectedFontSize: 11,
                        items: const [
                          BottomNavigationBarItem(
                            icon: Icon(Icons.home),
                            label: 'Home',
                          ),
                          BottomNavigationBarItem(
                            icon: Icon(Icons.receipt_long_outlined),
                            label: 'My Requests',
                          ),
                          BottomNavigationBarItem(
                            icon: Icon(Icons.chat_bubble_outline),
                            label: 'Messages',
                          ),
                          BottomNavigationBarItem(
                            icon: Icon(Icons.person_outline),
                            label: 'Profile',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}