import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:nexus/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:nexus/features/main/nav_items.dart';
import 'package:nexus/features/settings/presentation/cubit/theme_cubit.dart';

class MainScaffold extends StatefulWidget {
  final Widget child;
  const MainScaffold({super.key, required this.child});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  @override
  Widget build(BuildContext context) {
    final authCubit = context.watch<AuthCubit>();
    final themeCubit = context.watch<ThemeCubit>();
    final isDarkMode = themeCubit.state == ThemeMode.dark;

    final visibleNavItems = navItems
        .where((item) => authCubit.hasAnyPermission(item.permissions))
        .toList();

    if (visibleNavItems.isEmpty) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final location = GoRouterState.of(context).matchedLocation;
    int currentIndex = visibleNavItems.indexWhere(
      (item) => location.startsWith(item.route),
    );
    if (currentIndex == -1) currentIndex = 0;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: ResponsiveBuilder(
        builder: (context, sizingInformation) {
          if (sizingInformation.isMobile) {
            return Scaffold(
              body: widget.child,
              bottomNavigationBar: BottomNavigationBar(
                currentIndex: currentIndex,
                onTap: (index) => context.go(visibleNavItems[index].route),
                items: visibleNavItems
                    .map(
                      (item) => BottomNavigationBarItem(
                        icon: Icon(item.icon),
                        label: item.label,
                      ),
                    )
                    .toList(),
                type: BottomNavigationBarType.fixed,
              ),
            );
          }

          return Scaffold(
            body: Row(
              children: [
                NavigationRail(
                  extended: MediaQuery.sizeOf(context).width >= 800,
                  selectedIndex: currentIndex,
                  onDestinationSelected: (index) =>
                      context.go(visibleNavItems[index].route),
                  leading: Column(
                    children: [
                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          "NEXUS",
                          style: Theme.of(context).textTheme.headlineLarge
                              ?.copyWith(
                                color: Theme.of(context).colorScheme.onSurface,
                              ),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                  trailing: Expanded(
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 20.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              color: Theme.of(context).colorScheme.onSurface,
                              icon: Icon(
                                isDarkMode
                                    ? Icons.light_mode_outlined
                                    : Icons.dark_mode_outlined,
                              ),
                              onPressed: () =>
                                  context.read<ThemeCubit>().toggleTheme(),
                              tooltip: 'Toggle Theme',
                            ),
                            const SizedBox(height: 8),
                            IconButton(
                              color: Theme.of(context).colorScheme.onSurface,
                              icon: const Icon(Icons.logout),
                              onPressed: () =>
                                  context.read<AuthCubit>().logout(),
                              tooltip: 'Logout',
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  destinations: visibleNavItems
                      .map(
                        (item) => NavigationRailDestination(
                          icon: Icon(item.icon),
                          label: Text(
                            item.label,
                            style: const TextStyle(fontFamily: 'Vazirmatn'),
                          ),
                        ),
                      )
                      .toList(),
                ),

                Expanded(child: widget.child),
              ],
            ),
          );
        },
      ),
    );
  }
}
