import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/widgets/custom_error_widget.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../bloc/restaurants_bloc.dart';
import '../bloc/restaurants_event.dart';
import '../bloc/restaurants_state.dart';
import '../widgets/restaurant_card.dart';

class RestaurantsListPage extends StatefulWidget {
  const RestaurantsListPage({super.key});

  @override
  State<RestaurantsListPage> createState() => _RestaurantsListPageState();
}

class _RestaurantsListPageState extends State<RestaurantsListPage> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    context.read<RestaurantsBloc>().add(const RestaurantsRequested());
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      context.read<RestaurantsBloc>().add(const RestaurantsLoadMoreRequested());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Restaurants'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => _searchQuery = value),
              decoration: InputDecoration(
                hintText: 'Search restaurants...',
                prefixIcon: const Icon(Icons.search),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ),
      ),
      body: BlocListener<RestaurantsBloc, RestaurantsState>(
        listener: (context, state) {
          if (state is RestaurantsOperationSuccess) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          } else if (state is RestaurantsError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Theme.of(context).colorScheme.error,
              ),
            );
          }
        },
        child: BlocBuilder<RestaurantsBloc, RestaurantsState>(
          builder: (context, state) {
            if (state is RestaurantsLoading) {
              return const LoadingWidget();
            }

            if (state is RestaurantsError &&
                state.message.contains('Server error')) {
              return CustomErrorWidget(
                message: state.message,
                onRetry: () => context.read<RestaurantsBloc>().add(
                  const RestaurantsRequested(),
                ),
              );
            }

            if (state is RestaurantsLoaded) {
              final filteredItems = state.items.where((restaurant) {
                return restaurant.name.toLowerCase().contains(
                  _searchQuery.toLowerCase(),
                );
              }).toList();

              if (filteredItems.isEmpty && _searchQuery.isNotEmpty) {
                return const Center(child: Text('No restaurants found'));
              }

              return RefreshIndicator(
                onRefresh: () async {
                  context.read<RestaurantsBloc>().add(
                    const RestaurantsRequested(refresh: true),
                  );
                },
                child: ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.all(16),
                  itemCount: filteredItems.length + (state.hasMore ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index >= filteredItems.length) {
                      return const Padding(
                        padding: EdgeInsets.symmetric(vertical: 16.0),
                        child: LoadingWidget(),
                      );
                    }

                    final restaurant = filteredItems[index];
                    return RestaurantCard(
                      restaurant: restaurant,
                      onTap: () async {
                        await context.push(
                          '${Routes.restaurants}/${restaurant.id}',
                          extra: restaurant,
                        );
                        if (context.mounted) {
                          context.read<RestaurantsBloc>().add(
                            const RestaurantsRequested(refresh: true),
                          );
                        }
                      },
                    );
                  },
                ),
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await context.push(Routes.restaurantAdd);
          if (context.mounted) {
            context.read<RestaurantsBloc>().add(
              const RestaurantsRequested(refresh: true),
            );
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
