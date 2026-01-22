import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/l10n/l10n_extension.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/theme/color_schemes.dart';
import '../../../../core/utils/session_manager.dart';
import '../../../../core/widgets/custom_error_widget.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../bloc/orders_bloc.dart';
import '../bloc/orders_event.dart';
import '../bloc/orders_state.dart';
import '../widgets/order_card.dart';

class OrdersPage extends StatefulWidget {
  final SessionManager sessionManager;

  const OrdersPage({super.key, required this.sessionManager});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
  @override
  void initState() {
    super.initState();
    final userId = widget.sessionManager.getUserId() ?? '';
    context.read<OrdersBloc>().add(WatchOrdersStarted(userId));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          context.l10n.myOrders,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      body: BlocBuilder<OrdersBloc, OrdersState>(
        builder: (context, state) {
          if (state is OrdersLoading) {
            return const LoadingWidget();
          }

          if (state is OrdersError) {
            return CustomErrorWidget(
              message: state.message,
              onRetry: () {
                final userId = widget.sessionManager.getUserId() ?? '';
                context.read<OrdersBloc>().add(WatchOrdersStarted(userId));
              },
            );
          }

          if (state is OrdersLoaded) {
            if (state.orders.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.shopping_bag_outlined,
                      size: 80,
                      color: AppColors.grey.shade400,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      context.l10n.noOrdersYet,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.grey.shade600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      context.l10n.startOrderingNow,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.grey.shade500,
                      ),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: () => context.go(Routes.restaurants),
                      child: Text(context.l10n.browseRestaurants),
                    ),
                  ],
                ),
              );
            }

            return RefreshIndicator(
              onRefresh: () async {
                final userId = widget.sessionManager.getUserId() ?? '';
                context.read<OrdersBloc>().add(WatchOrdersStarted(userId));
              },
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: state.orders.length,
                itemBuilder: (context, index) {
                  final order = state.orders[index];
                  return OrderCard(
                    order: order,
                    onTap: () {
                      context.push(
                        Routes.orderTracking.replaceAll(':id', order.orderId),
                      );
                    },
                  );
                },
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
