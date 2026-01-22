import 'package:flutter/material.dart';
import '../../../../core/theme/color_schemes.dart';

String formatOrderStatus(String status) {
  switch (status.toLowerCase()) {
    case 'pending':
      return 'Pending';
    case 'preparing':
      return 'Preparing';
    case 'on_the_way':
      return 'On The Way';
    case 'out_for_delivery':
      return 'Out For Delivery';
    case 'delivered':
      return 'Delivered';
    case 'cancelled':
      return 'Cancelled';
    default:
      if (status.isEmpty) return status;
      return status[0].toUpperCase() + status.substring(1).toLowerCase();
  }
}

Color getOrderStatusColor(String status) {
  switch (status.toLowerCase()) {
    case 'pending':
      return AppColors.orange;
    case 'preparing':
    case 'processing':
      return AppColors.blue;
    case 'on_the_way':
    case 'out_for_delivery':
      return AppColors.purple;
    case 'delivered':
      return AppColors.green;
    case 'cancelled':
      return AppColors.red;
    default:
      return AppColors.grey;
  }
}
