import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/color_schemes.dart';
import '../../../../core/utils/currency_helper.dart';
import '../../../../core/widgets/custom_error_widget.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../domain/entities/driver_info.dart';
import '../../domain/entities/order.dart';
import '../../domain/entities/order_item.dart';
import '../bloc/orders_bloc.dart';
import '../bloc/orders_event.dart';
import '../bloc/orders_state.dart';
import '../utils/order_ui_helpers.dart';
import '../widgets/cancellation_reason_dialog.dart';
import '../widgets/delivery_status_dropdown.dart';
import '../widgets/driver_assignment_dropdown.dart';
import '../widgets/driver_location_map.dart';
import '../widgets/driver_simulation_controls.dart';
import '../widgets/eta_picker.dart';
import '../widgets/order_status_dropdown.dart';
import '../widgets/order_timeline.dart';

class OrderDetailsPage extends StatefulWidget {
  final OrderEntity order;

  const OrderDetailsPage({super.key, required this.order});

  @override
  State<OrderDetailsPage> createState() => _OrderDetailsPageState();
}

class _OrderDetailsPageState extends State<OrderDetailsPage> {
  late OrderEntity _currentOrder;
  List<OrderItemEntity>? _items;
  bool _isSimulationActive = false;

  @override
  void initState() {
    super.initState();
    _currentOrder = widget.order;
    context.read<OrdersBloc>().add(LoadOrderDetails(_currentOrder));
    context.read<OrdersBloc>().add(WatchOrdersStarted());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OrdersBloc, OrdersState>(
      listener: (context, state) {
        if (state is OrderUpdateSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: AppColors.success,
            ),
          );
          context.read<OrdersBloc>().add(LoadOrderDetails(_currentOrder));
        } else if (state is OrderUpdateError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: AppColors.error,
            ),
          );
        } else if (state is OrderStatusUpdated) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
          context.read<OrdersBloc>().add(LoadOrderDetails(_currentOrder));
        } else if (state is OrderDetailsLoaded) {
          setState(() {
            _currentOrder = state.order;
            _items = state.items;
          });
        } else if (state is OrdersLoaded) {
          try {
            final updatedOrder = state.orders.firstWhere(
              (order) => order.id == _currentOrder.id,
            );
            setState(() {
              _currentOrder = updatedOrder;
            });
          } catch (_) {}
        } else if (state is DriverSimulationActive) {
          setState(() {
            _isSimulationActive = state.orderId == _currentOrder.id;
          });
        } else if (state is OrdersInitial) {
          setState(() {
            _isSimulationActive = false;
          });
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: Text('Order #${_currentOrder.id.substring(0, 8)}'),
            actions: [
              IconButton(
                icon: const Icon(Icons.refresh),
                onPressed: () {
                  context.read<OrdersBloc>().add(
                    LoadOrderDetails(_currentOrder),
                  );
                },
                tooltip: 'Refresh',
              ),
            ],
          ),
          body: (state is OrdersLoading && _items == null)
              ? const LoadingWidget()
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (state is OrderUpdating)
                        const LinearProgressIndicator(),

                      OrderTimeline(
                        orderStatus: _currentOrder.orderStatus,
                        deliveryStatus: _currentOrder.deliveryStatus,
                        createdAt: _currentOrder.createdAt,
                        updatedAt: _currentOrder.updatedAt,
                        estimatedDeliveryTime:
                            _currentOrder.estimatedDeliveryTime,
                      ),
                      const SizedBox(height: 24),

                      if (_currentOrder.cancellationReason != null &&
                          _currentOrder.cancellationReason!.isNotEmpty) ...[
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppColors.error.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppColors.error),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Row(
                                children: [
                                  Icon(
                                    Icons.cancel,
                                    color: AppColors.error,
                                    size: 20,
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    'Cancellation Reason',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.error,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Text(
                                _currentOrder.cancellationReason!,
                                style: const TextStyle(fontSize: 15),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],

                      _buildStatusManagementSection(context),
                      const SizedBox(height: 24),

                      if (_currentOrder.orderStatus != 'pending') ...[
                        _buildDriverManagementSection(context),
                        const SizedBox(height: 24),
                      ],

                      if (_currentOrder.driver?.lat != null &&
                          _currentOrder.driver?.lng != null &&
                          _currentOrder.deliveryStatus != 'delivered' &&
                          _currentOrder.orderStatus != 'pending') ...[
                        const Text(
                          'Driver Location',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        DriverLocationMap(
                          latitude: _currentOrder.driver!.lat,
                          longitude: _currentOrder.driver!.lng,
                          userLat: _currentOrder.userLat,
                          userLng: _currentOrder.userLng,
                        ),
                        const SizedBox(height: 24),
                      ],

                      if (_currentOrder.driver != null &&
                          _currentOrder.orderStatus != 'canceled' &&
                          _currentOrder.orderStatus != 'pending') ...[
                        DriverSimulationControls(
                          isSimulationActive: _isSimulationActive,
                          isDriverAssigned: true,
                          onStartSimulation: () {
                            context.read<OrdersBloc>().add(
                              StartDriverSimulation(
                                orderId: _currentOrder.id,
                                currentLat: _currentOrder.driver?.lat,
                                currentLng: _currentOrder.driver?.lng,
                                userLat: _currentOrder.userLat,
                                userLng: _currentOrder.userLng,
                              ),
                            );
                          },
                          onStopSimulation: () {
                            context.read<OrdersBloc>().add(
                              StopDriverSimulation(),
                            );
                          },
                        ),
                        const SizedBox(height: 24),
                      ],

                      if (_currentOrder.driver != null &&
                          _currentOrder.orderStatus != 'canceled' &&
                          _currentOrder.orderStatus != 'pending') ...[
                        ETAPicker(
                          currentETA: _currentOrder.estimatedDeliveryTime,
                          onETASaved: (eta) {
                            context.read<OrdersBloc>().add(
                              UpdateETA(
                                orderId: _currentOrder.id,
                                estimatedDeliveryTime: eta,
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 24),
                      ],

                      _buildCustomerSection(context),
                      const SizedBox(height: 24),

                      const Text(
                        'Items',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      if (_items != null)
                        ..._items!.map((item) => _buildOrderItem(item))
                      else if (state is OrdersError)
                        CustomErrorWidget(
                          message: state.message,
                          onRetry: () {
                            context.read<OrdersBloc>().add(
                              LoadOrderDetails(_currentOrder),
                            );
                          },
                        )
                      else
                        const Center(child: LoadingWidget()),
                      const SizedBox(height: 24),

                      _buildTotalSection(context),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
        );
      },
    );
  }

  Widget _buildStatusManagementSection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceDark,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Status Management',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Order Status',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.grey,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    IgnorePointer(
                      ignoring: _currentOrder.deliveryStatus == 'canceled',
                      child: Opacity(
                        opacity: _currentOrder.deliveryStatus == 'canceled'
                            ? 0.5
                            : 1.0,
                        child: OrderStatusDropdown(
                          currentStatus: _currentOrder.orderStatus,
                          onStatusChanged: (newStatus) {
                            if (newStatus == 'canceled') {
                              _showCancellationDialog(
                                context: context,
                                title: 'Cancel Order',
                                message:
                                    'Please provide a reason for canceling this order:',
                                onConfirm: (reason) {
                                  context.read<OrdersBloc>().add(
                                    UpdateOrderStatus(
                                      orderId: _currentOrder.id,
                                      status: newStatus,
                                      cancellationReason: reason,
                                    ),
                                  );
                                },
                              );
                            } else {
                              _showConfirmationDialog(
                                context: context,
                                title: 'Update Order Status',
                                message:
                                    'Are you sure you want to change order status to "${formatOrderStatus(newStatus)}"?',
                                onConfirm: () {
                                  context.read<OrdersBloc>().add(
                                    UpdateOrderStatus(
                                      orderId: _currentOrder.id,
                                      status: newStatus,
                                    ),
                                  );
                                },
                              );
                            }
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Delivery Status',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.grey,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    IgnorePointer(
                      ignoring:
                          _currentOrder.orderStatus == 'canceled' ||
                          _currentOrder.orderStatus == 'pending',
                      child: Opacity(
                        opacity:
                            (_currentOrder.orderStatus == 'canceled' ||
                                _currentOrder.orderStatus == 'pending')
                            ? 0.5
                            : 1.0,
                        child: DeliveryStatusDropdown(
                          currentStatus: _currentOrder.deliveryStatus,
                          onStatusChanged: (newStatus) {
                            if (newStatus == 'canceled') {
                              _showCancellationDialog(
                                context: context,
                                title: 'Cancel Delivery',
                                message:
                                    'Please provide a reason for canceling this delivery:',
                                onConfirm: (reason) {
                                  context.read<OrdersBloc>().add(
                                    UpdateDeliveryStatus(
                                      orderId: _currentOrder.id,
                                      status: newStatus,
                                      cancellationReason: reason,
                                    ),
                                  );
                                },
                              );
                            } else {
                              context.read<OrdersBloc>().add(
                                UpdateDeliveryStatus(
                                  orderId: _currentOrder.id,
                                  status: newStatus,
                                ),
                              );
                            }
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDriverManagementSection(BuildContext context) {
    // Disable driver management if order is canceled/delivered or delivery is on_the_way/delivered
    final canEditDriver =
        _currentOrder.orderStatus != 'canceled' &&
        _currentOrder.orderStatus != 'delivered' &&
        _currentOrder.deliveryStatus != 'on_the_way' &&
        _currentOrder.deliveryStatus != 'delivered';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.purple.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.purple[100]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                'Driver Management',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              if (!canEditDriver) ...[
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.grey.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    'Locked',
                    style: TextStyle(
                      fontSize: 11,
                      color: AppColors.grey,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 12),
          if (!canEditDriver)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.orange.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: AppColors.orange.withValues(alpha: 0.3),
                ),
              ),
              child: Row(
                children: [
                  const Icon(Icons.lock, size: 16, color: AppColors.orange),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Driver cannot be changed when order is canceled/delivered or delivery is in progress',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.orange.withValues(alpha: 0.9),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          if (!canEditDriver) const SizedBox(height: 12),
          if (_currentOrder.driver != null) ...[
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.purple[100]!),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 20,
                        backgroundColor: AppColors.purple,
                        child: Icon(Icons.person, color: AppColors.white),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _currentOrder.driver!.name ?? 'Unknown',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              _currentOrder.driver!.phone ?? '',
                              style: TextStyle(
                                fontSize: 13,
                                color: AppColors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          Icons.close,
                          color: canEditDriver ? AppColors.red : AppColors.grey,
                        ),
                        onPressed: canEditDriver
                            ? () {
                                _showConfirmationDialog(
                                  context: context,
                                  title: 'Remove Driver',
                                  message:
                                      'Are you sure you want to remove the assigned driver?',
                                  onConfirm: () {
                                    context.read<OrdersBloc>().add(
                                      AssignDriver(
                                        orderId: _currentOrder.id,
                                        driverInfo: const DriverInfo(),
                                      ),
                                    );
                                  },
                                );
                              }
                            : null,
                        tooltip: canEditDriver
                            ? 'Remove Driver'
                            : 'Cannot remove driver',
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
          ],
          IgnorePointer(
            ignoring: !canEditDriver,
            child: Opacity(
              opacity: canEditDriver ? 1.0 : 0.5,
              child: DriverAssignmentDropdown(
                currentDriver: _currentOrder.driver,
                userLat: _currentOrder.userLat,
                userLng: _currentOrder.userLng,
                onDriverSelected: (driver) {
                  _showConfirmationDialog(
                    context: context,
                    title: 'Assign Driver',
                    message:
                        'Are you sure you want to assign ${driver.name} to this order?',
                    onConfirm: () {
                      context.read<OrdersBloc>().add(
                        AssignDriver(
                          orderId: _currentOrder.id,
                          driverInfo: driver,
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomerSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Delivery Details',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Card(
          elevation: 0,
          color: AppColors.grey[100],
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const Icon(Icons.location_on, color: AppColors.red),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    _currentOrder.deliveryAddress,
                    style: const TextStyle(fontSize: 15),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOrderItem(OrderItemEntity item) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.grey[200],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              '${item.quantity}x',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.itemName, style: const TextStyle(fontSize: 16)),
                if (item.selectedVariants.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: item.selectedVariants.map((variant) {
                      return Chip(
                        label: Text(
                          '${variant.variantName}: ${variant.selectedOption}',
                          style: const TextStyle(fontSize: 11),
                        ),
                        backgroundColor: AppColors.primary.withValues(
                          alpha: 0.1,
                        ),
                        labelStyle: const TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w500,
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        visualDensity: VisualDensity.compact,
                      );
                    }).toList(),
                  ),
                ],
              ],
            ),
          ),
          Text(
            '${(item.price * item.quantity).toStringAsFixed(2)} ${getCurrency(context)}',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildTotalSection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Theme.of(context).primaryColor),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Total Amount',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Text(
            '${_currentOrder.totalAmount.toStringAsFixed(2)} ${getCurrency(context)}',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).primaryColor,
            ),
          ),
        ],
      ),
    );
  }

  void _showConfirmationDialog({
    required BuildContext context,
    required String title,
    required String message,
    required VoidCallback onConfirm,
  }) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              onConfirm();
            },
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }

  void _showCancellationDialog({
    required BuildContext context,
    required String title,
    required String message,
    required Function(String) onConfirm,
  }) async {
    final reason = await showDialog<String>(
      context: context,
      builder: (dialogContext) =>
          CancellationReasonDialog(title: title, message: message),
    );

    if (reason != null && reason.isNotEmpty) {
      onConfirm(reason);
    }
  }
}
