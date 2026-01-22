// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../l10n/l10n_extension.dart';
import '../theme/color_schemes.dart';

class MainShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainShell({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          indicatorColor: AppColors.transparent,
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return TextStyle(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              );
            }
            return const TextStyle(fontSize: 12);
          }),
          iconTheme: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return IconThemeData(
                color: Theme.of(context).colorScheme.primary,
                size: 28,
              );
            }
            return const IconThemeData(size: 24, color: AppColors.textSecondary);
          }),
        ),
        child: NavigationBar(
          backgroundColor: Theme.of(context).colorScheme.surface,
          elevation: 0,
          selectedIndex: navigationShell.currentIndex,
          onDestinationSelected: (index) {
            navigationShell.goBranch(
              index,
              initialLocation: index == navigationShell.currentIndex,
            );
          },
          destinations: [
            _buildDestination(
              context,
              index: 0,
              icon: Icons.restaurant_outlined,
              selectedIcon: Icons.restaurant,
              label: context.l10n.restaurants,
            ),
            _buildDestination(
              context,
              index: 1,
              icon: Icons.shopping_cart_outlined,
              selectedIcon: Icons.shopping_cart,
              label: context.l10n.cart,
            ),
            _buildDestination(
              context,
              index: 2,
              icon: Icons.receipt_long_outlined,
              selectedIcon: Icons.receipt_long,
              label: context.l10n.myOrders,
            ),
            _buildDestination(
              context,
              index: 3,
              icon: Icons.person_outline,
              selectedIcon: Icons.person,
              label: context.l10n.profile,
            ),
          ],
        ),
      ),
    );
  }

  NavigationDestination _buildDestination(
    BuildContext context, {
    required int index,
    required IconData icon,
    required IconData selectedIcon,
    required String label,
  }) {
    final isSelected = navigationShell.currentIndex == index;

    return NavigationDestination(
      icon: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        transform: Matrix4.identity()
          ..scale(isSelected ? 1.0 : 0.9, isSelected ? 1.0 : 0.9),
        child: Icon(isSelected ? selectedIcon : icon),
      ),
      label: label,
    );
  }
}
