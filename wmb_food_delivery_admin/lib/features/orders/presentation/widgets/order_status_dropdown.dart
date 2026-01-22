import '../../../../core/theme/color_schemes.dart';
import 'package:flutter/material.dart';

class OrderStatusDropdown extends StatelessWidget {
  final String currentStatus;
  final Function(String) onStatusChanged;

  const OrderStatusDropdown({
    super.key,
    required this.currentStatus,
    required this.onStatusChanged,
  });

  static const List<String> _statuses = [
    'pending',
    'confirmed',
    'delivered',
    'canceled',
  ];

  static const Map<String, String> _statusLabels = {
    'pending': 'Pending',
    'confirmed': 'Confirmed',
    'delivered': 'Delivered',
    'canceled': 'Canceled',
  };

  static const Map<String, Color> _statusColors = {
    'pending': AppColors.orange,
    'confirmed': AppColors.blue,
    'delivered': AppColors.green,
    'canceled': AppColors.red,
  };

  @override
  Widget build(BuildContext context) {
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
        return Icons.schedule;
      case 'confirmed':
        return Icons.check_circle;
      case 'delivered':
        return Icons.done_all;
      case 'canceled':
        return Icons.cancel;
      default:
        return Icons.info;
    }
  }
}
