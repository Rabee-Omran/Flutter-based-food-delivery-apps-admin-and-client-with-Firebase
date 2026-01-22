import '../../../../core/theme/color_schemes.dart';
import 'package:flutter/material.dart';

class DeliveryStatusDropdown extends StatelessWidget {
  final String currentStatus;
  final Function(String) onStatusChanged;

  const DeliveryStatusDropdown({
    super.key,
    required this.currentStatus,
    required this.onStatusChanged,
  });

  static const List<String> _statuses = [
    'pending',
    'assigned',
    'on_the_way',
    'delivered',
    'canceled',
  ];

  static const Map<String, String> _statusLabels = {
    'pending': 'Pending',
    'assigned': 'Assigned',
    'on_the_way': 'On the Way',
    'delivered': 'Delivered',
    'canceled': 'Canceled',
  };

  static const Map<String, Color> _statusColors = {
    'pending': AppColors.grey,
    'assigned': AppColors.purple,
    'on_the_way': AppColors.blue,
    'delivered': AppColors.green,
    'canceled': AppColors.red,
  };

  @override
  Widget build(BuildContext context) {
    if (currentStatus.isEmpty) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.grey.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.grey, width: 1),
        ),
        child: const Text(
          'No delivery status',
          style: TextStyle(color: AppColors.grey, fontSize: 14),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: _statusColors[currentStatus]?.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: _statusColors[currentStatus] ?? AppColors.grey,
          width: 1,
        ),
      ),
      child: DropdownButton<String>(
        value: currentStatus,
        underline: const SizedBox(),
        isDense: true,
        icon: Icon(Icons.arrow_drop_down, color: _statusColors[currentStatus]),
        style: TextStyle(
          color: _statusColors[currentStatus],
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
        items: _statuses.map((status) {
          return DropdownMenuItem<String>(
            value: status,
            child: Row(
              children: [
                Icon(
                  _getStatusIcon(status),
                  size: 16,
                  color: _statusColors[status],
                ),
                const SizedBox(width: 8),
                Text(_statusLabels[status] ?? status),
              ],
            ),
          );
        }).toList(),
        onChanged: (newStatus) {
          if (newStatus != null && newStatus != currentStatus) {
            onStatusChanged(newStatus);
          }
        },
      ),
    );
  }

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'pending':
        return Icons.hourglass_empty;
      case 'assigned':
        return Icons.assignment_ind;
      case 'on_the_way':
        return Icons.delivery_dining;
      case 'delivered':
        return Icons.check_circle;
      case 'canceled':
        return Icons.cancel;
      default:
        return Icons.info;
    }
  }
}
