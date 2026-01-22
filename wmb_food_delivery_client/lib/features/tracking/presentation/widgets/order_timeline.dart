import 'package:flutter/material.dart';

import '../../../../core/l10n/l10n_extension.dart';
import '../../../../core/theme/color_schemes.dart';
import '../../../../core/utils/datetime_helper.dart';

class OrderTimeline extends StatelessWidget {
  final String orderStatus;
  final String deliveryStatus;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final DateTime? estimatedDeliveryTime;

  const OrderTimeline({
    super.key,
    required this.orderStatus,
    required this.deliveryStatus,
    required this.createdAt,
    this.updatedAt,
    this.estimatedDeliveryTime,
  });

  @override
  Widget build(BuildContext context) {
    final steps = _buildTimelineSteps(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2C2C2C) : AppColors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark ? AppColors.grey[800]! : AppColors.grey[300]!,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ...steps.map(
            (step) => _TimelineItem(
              title: step['title'] as String,
              subtitle: step['subtitle'] as String?,
              isActive: step['isActive'] as bool,
              isCompleted: step['isCompleted'] as bool,
              color: step['color'] as Color,
              icon: step['icon'] as IconData,
              isLast: step == steps.last,
            ),
          ),
        ],
      ),
    );
  }

  List<Map<String, dynamic>> _buildTimelineSteps(BuildContext context) {
    final steps = <Map<String, dynamic>>[];

    steps.add({
      'title': context.l10n.orderCreated,
      'subtitle': DateTimeHelper.formatDateWithTime(context, createdAt),
      'isActive': orderStatus == 'pending',
      'isCompleted': true,
      'color': AppColors.blue,
      'icon': Icons.receipt_long,
    });

    final isConfirmed = ['confirmed', 'delivered'].contains(orderStatus);
    steps.add({
      'title': context.l10n.orderConfirmed,
      'subtitle': isConfirmed && updatedAt != null
          ? DateTimeHelper.formatDateWithTime(context, updatedAt!)
          : null,
      'isActive': orderStatus == 'confirmed' && deliveryStatus.isEmpty,
      'isCompleted': isConfirmed,
      'color': AppColors.green,
      'icon': Icons.check_circle,
    });

    if (deliveryStatus.isNotEmpty) {
      final isAssigned = [
        'assigned',
        'on_the_way',
        'delivered',
      ].contains(deliveryStatus);
      steps.add({
        'title': context.l10n.driverAssigned,
        'subtitle': isAssigned && updatedAt != null
            ? DateTimeHelper.formatDateWithTime(context, updatedAt!)
            : null,
        'isActive': deliveryStatus == 'assigned',
        'isCompleted': isAssigned,
        'color': AppColors.purple,
        'icon': Icons.assignment_ind,
      });

      final isOnTheWay = ['on_the_way', 'delivered'].contains(deliveryStatus);
      steps.add({
        'title': context.l10n.onTheWay,
        'subtitle': isOnTheWay
            ? (estimatedDeliveryTime != null
                  ? '${context.l10n.etaPrefix} ${DateTimeHelper.formatTime(context, estimatedDeliveryTime!)}'
                  : null)
            : null,
        'isActive': deliveryStatus == 'on_the_way',
        'isCompleted': isOnTheWay,
        'color': AppColors.orange,
        'icon': Icons.delivery_dining,
      });
    }

    final isDelivered =
        orderStatus == 'delivered' || deliveryStatus == 'delivered';
    steps.add({
      'title': context.l10n.delivered,
      'subtitle': isDelivered && updatedAt != null
          ? DateTimeHelper.formatDateWithTime(context, updatedAt!)
          : null,
      'isActive': false,
      'isCompleted': isDelivered,
      'color': AppColors.success,
      'icon': Icons.done_all,
    });

    if (orderStatus == 'canceled') {
      steps.add({
        'title': context.l10n.canceled,
        'subtitle': updatedAt != null
            ? DateTimeHelper.formatDateWithTime(context, updatedAt!)
            : null,
        'isActive': true,
        'isCompleted': true,
        'color': AppColors.red,
        'icon': Icons.cancel,
      });
    }

    return steps;
  }
}

class _TimelineItem extends StatelessWidget {
  final String title;
  final String? subtitle;
  final bool isActive;
  final bool isCompleted;
  final Color color;
  final IconData icon;
  final bool isLast;

  const _TimelineItem({
    required this.title,
    this.subtitle,
    required this.isActive,
    required this.isCompleted,
    required this.color,
    required this.icon,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final iconColor = isCompleted ? color : AppColors.grey;
    final textColor = isCompleted
        ? (Theme.of(context).textTheme.bodyLarge?.color ??
              AppColors.black.withValues(alpha: .87))
        : AppColors.grey;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: isActive
                      ? color
                      : (isCompleted
                            ? color.withValues(alpha: 0.2)
                            : (isDark
                                  ? AppColors.grey[800]
                                  : AppColors.grey[200])),
                  shape: BoxShape.circle,
                  border: Border.all(color: iconColor, width: 2),
                ),
                child: Icon(
                  icon,
                  size: 20,
                  color: isActive ? AppColors.white : iconColor,
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    color: isCompleted
                        ? color.withValues(alpha: 0.5)
                        : (isDark ? AppColors.grey[800] : AppColors.grey[300]),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
                      color: textColor,
                    ),
                  ),
                  if (subtitle != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        subtitle!,
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.grey[600],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
