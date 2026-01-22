// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/custom_error_widget.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../bloc/menus_bloc.dart';
import '../bloc/menus_event.dart';
import '../bloc/menus_state.dart';
import '../widgets/menu_item_card.dart';
import '../../../../core/theme/color_schemes.dart';

class MenuItemListPage extends StatefulWidget {
  final String restaurantId;
  final String restaurantName;

  const MenuItemListPage({
    super.key,
    required this.restaurantId,
    required this.restaurantName,
  });

  @override
  State<MenuItemListPage> createState() => _MenuItemListPageState();
}

class _MenuItemListPageState extends State<MenuItemListPage> {
  @override
  void initState() {
    super.initState();
    context.read<MenusBloc>().add(MenuRequested(widget.restaurantId));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${widget.restaurantName} Menu')),
      body: BlocConsumer<MenusBloc, MenusState>(
        listener: (context, state) {
          if (state is MenusOperationSuccess) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          if (state is MenusLoading) {
            return const LoadingWidget();
          }

          if (state is MenusError) {
            return CustomErrorWidget(
              message: state.message,
              onRetry: () {
                context.read<MenusBloc>().add(
                  MenuRequested(widget.restaurantId),
                );
              },
            );
          }

          if (state is MenusLoaded || state is MenusOperationSuccess) {
            final items = state is MenusLoaded
                ? state.items
                : (context.read<MenusBloc>().state as MenusLoaded).items;

            if (items.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.restaurant_menu,
                      size: 64,
                      color: AppColors.grey,
                    ),
                    const SizedBox(height: 16),
                    const Text('No menu items yet'),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () async {
                        final result = await context.push(
                          '/restaurants/${widget.restaurantId}/menu/add',
                        );
                        // Refresh list if add was successful
                        if (mounted && result == true) {
                          context.read<MenusBloc>().add(
                            MenuRequested(widget.restaurantId, refresh: true),
                          );
                        }
                      },
                      child: const Text('Add Menu Item'),
                    ),
                  ],
                ),
              );
            }

            return RefreshIndicator(
              onRefresh: () async {
                context.read<MenusBloc>().add(
                  MenuRequested(widget.restaurantId, refresh: true),
                );
              },
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final item = items[index];
                  return MenuItemCard(
                    item: item,
                    onEdit: () async {
                      final result = await context.push(
                        '/restaurants/${widget.restaurantId}/menu/edit/${item.id}',
                        extra: {'item': item},
                      );
                      // Refresh list if edit was successful
                      if (mounted && result == true) {
                        context.read<MenusBloc>().add(
                          MenuRequested(widget.restaurantId, refresh: false),
                        );
                      }
                    },
                    onDelete: () => _showDeleteDialog(context, item.id),
                  );
                },
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await context.push(
            '/restaurants/${widget.restaurantId}/menu/add',
          );
          // Refresh list if add was successful
          if (mounted && result == true) {
            context.read<MenusBloc>().add(
              MenuRequested(widget.restaurantId, refresh: true),
            );
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, String id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Menu Item'),
        content: const Text('Are you sure you want to delete this item?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<MenusBloc>().add(
                MenuItemDeleted(id, widget.restaurantId),
              );
              Navigator.pop(context);
            },
            child: const Text('Delete', style: TextStyle(color: AppColors.red)),
          ),
        ],
      ),
    );
  }
}
