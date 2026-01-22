// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/widgets/app_image.dart';
import '../../../reviews/presentation/widgets/admin_restaurant_reviews_list.dart';
import '../../domain/entities/restaurant.dart';
import '../bloc/restaurants_bloc.dart';
import '../bloc/restaurants_event.dart';
import '../bloc/restaurants_state.dart';
import '../../../../core/theme/color_schemes.dart';

class RestaurantDetailsPage extends StatefulWidget {
  final Restaurant restaurant;

  const RestaurantDetailsPage({super.key, required this.restaurant});

  @override
  State<RestaurantDetailsPage> createState() => _RestaurantDetailsPageState();
}

class _RestaurantDetailsPageState extends State<RestaurantDetailsPage> {
  late Restaurant _currentRestaurant;

  @override
  void initState() {
    super.initState();
    _currentRestaurant = widget.restaurant;
  }

  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Restaurant'),
        content: Text(
          'Are you sure you want to delete ${_currentRestaurant.name}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<RestaurantsBloc>().add(
                RestaurantDeleted(_currentRestaurant.id),
              );
              Navigator.pop(dialogContext);
            },
            child: const Text('Delete', style: TextStyle(color: AppColors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<RestaurantsBloc, RestaurantsState>(
      listener: (context, state) {
        if (state is RestaurantsOperationSuccess) {
          context.pop();
        } else if (state is RestaurantDetailsLoaded) {
          setState(() {
            _currentRestaurant = state.restaurant;
          });
        }
      },
      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 250,
              pinned: true,
              actions: [
                IconButton(
                  icon: const Icon(Icons.edit, color: AppColors.white),
                  onPressed: () async {
                    await context.push(
                      '${Routes.restaurants}/${_currentRestaurant.id}/${Routes.restaurantEdit}',
                      extra: _currentRestaurant,
                    );
                    if (mounted) {
                      context.read<RestaurantsBloc>().add(
                        RestaurantDetailsRequested(_currentRestaurant.id),
                      );
                    }
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: AppColors.white),
                  onPressed: () => _confirmDelete(context),
                ),
              ],
              flexibleSpace: FlexibleSpaceBar(
                title: Text(
                  _currentRestaurant.name,
                  style: const TextStyle(
                    color: AppColors.white,
                    shadows: [Shadow(color: AppColors.black, blurRadius: 4)],
                  ),
                ),
                background: AppImage(
                  imageUrl: _currentRestaurant.imageUrl,
                  errorWidget: Container(
                    color: AppColors.grey[200],
                    child: const Icon(Icons.restaurant, size: 64),
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _currentRestaurant.cuisineType,
                              style: Theme.of(context).textTheme.titleLarge
                                  ?.copyWith(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.primary,
                                  ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(
                                  Icons.star,
                                  color: AppColors.amber,
                                  size: 20,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  _currentRestaurant.rating.toStringAsFixed(1),
                                  style: Theme.of(context).textTheme.bodyLarge
                                      ?.copyWith(fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '(${_currentRestaurant.reviewCount})',
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(color: AppColors.grey[600]),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    const Divider(),
                    const SizedBox(height: 16),
                    _buildInfoRow(
                      context,
                      Icons.location_on_outlined,
                      'Address',
                      _currentRestaurant.address,
                    ),
                    const SizedBox(height: 16),
                    _buildInfoRow(
                      context,
                      Icons.phone_outlined,
                      'Phone',
                      _currentRestaurant.phone,
                    ),
                    const SizedBox(height: 40),
                    ElevatedButton(
                      onPressed: () => context.push(
                        '${Routes.restaurants}/${_currentRestaurant.id}/menu',
                        extra: {'name': _currentRestaurant.name},
                      ),
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size.fromHeight(56),
                      ),
                      child: const Text('View Menu'),
                    ),
                    const SizedBox(height: 40),
                    const Divider(),
                    const SizedBox(height: 24),
                    Text(
                      'Reviews',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    AdminRestaurantReviewsList(
                      restaurantId: _currentRestaurant.id,
                    ),
                    const SizedBox(height: 120),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(
    BuildContext context,
    IconData icon,
    String label,
    String value,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 24, color: AppColors.grey[600]),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(height: 2),
              Text(value, style: Theme.of(context).textTheme.bodyLarge),
            ],
          ),
        ),
      ],
    );
  }
}
