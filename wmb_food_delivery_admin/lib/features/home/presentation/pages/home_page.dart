import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/routes.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Dashboard')),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: InkWell(
              onTap: () => context.push(Routes.restaurants),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.restaurant, size: 48),
                  SizedBox(height: 8),
                  Text('Restaurants'),
                ],
              ),
            ),
          ),
          Card(
            child: InkWell(
              onTap: () => context.push(Routes.orders),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.shopping_bag, size: 48),
                  SizedBox(height: 8),
                  Text('Orders'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
