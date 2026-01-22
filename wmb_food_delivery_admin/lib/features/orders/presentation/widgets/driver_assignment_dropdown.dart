import 'package:flutter/material.dart';

import '../../../../core/theme/color_schemes.dart';
import '../../domain/entities/driver_info.dart';

class DriverAssignmentDropdown extends StatelessWidget {
  final DriverInfo? currentDriver;
  final Function(DriverInfo) onDriverSelected;
  final double? userLat;
  final double? userLng;

  const DriverAssignmentDropdown({
    super.key,
    required this.currentDriver,
    required this.onDriverSelected,
    this.userLat,
    this.userLng,
  });

  static final List<DriverInfo> _mockDrivers = [
    const DriverInfo(
      id: 'driver1',
      name: 'Ahmed Hassan',
      phone: '+963 123 456 789',
      lat: 33.5138,
      lng: 36.2765,
    ),
    const DriverInfo(
      id: 'driver2',
      name: 'Mohammed Ali',
      phone: '+963 987 654 321',
      lat: 33.5102,
      lng: 36.2920,
    ),
    const DriverInfo(
      id: 'driver3',
      name: 'Omar Khalil',
      phone: '+963 555 123 456',
      lat: 33.5180,
      lng: 36.2650,
    ),
    const DriverInfo(
      id: 'driver4',
      name: 'Yusuf Ibrahim',
      phone: '+963 444 789 123',
      lat: 33.5050,
      lng: 36.2800,
    ),
  ];

  List<DriverInfo> _getDriversNearUser() {
    if (userLat == null || userLng == null) {
      return _mockDrivers;
    }

    return _mockDrivers.map((driver) {
      final distance =
          ((driver.lat! - userLat!).abs() + (driver.lng! - userLng!).abs()) / 2;
      final offsetRange = 0.005 + (distance * 0.1);
      final newLat =
          userLat! + (offsetRange * (driver.lat! > userLat! ? 1 : -1));
      final newLng =
          userLng! + (offsetRange * (driver.lng! > userLng! ? 1 : -1));

      return DriverInfo(
        id: driver.id,
        name: driver.name,
        phone: driver.phone,
        lat: newLat,
        lng: newLng,
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final drivers = _getDriversNearUser();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: currentDriver != null
            ? AppColors.purple.withValues(alpha: 0.1)
            : AppColors.grey.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: currentDriver != null ? AppColors.purple : AppColors.grey,
          width: 1,
        ),
      ),
      child: DropdownButton<String>(
        value: currentDriver?.id,
        hint: const Row(
          children: [
            Icon(Icons.person_add, size: 16, color: AppColors.grey),
            SizedBox(width: 8),
            Text('Assign Driver'),
          ],
        ),
        underline: const SizedBox(),
        isDense: true,
        isExpanded: true,
        icon: Icon(
          Icons.arrow_drop_down,
          color: currentDriver != null ? AppColors.purple : AppColors.grey,
        ),
        style: TextStyle(
          color: currentDriver != null ? AppColors.purple : AppColors.grey,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
        selectedItemBuilder: (BuildContext context) {
          return drivers.map((driver) {
            return Row(
              children: [
                const Icon(Icons.person, size: 14, color: AppColors.purple),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    driver.name ?? '',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.purple,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            );
          }).toList();
        },
        items: drivers.map((driver) {
          return DropdownMenuItem<String>(
            value: driver.id,
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 12,
                  backgroundColor: AppColors.purple,
                  child: Icon(Icons.person, size: 14, color: AppColors.white),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    '${driver.name ?? ''} - ${driver.phone ?? ''}',
                    style: const TextStyle(
                          fontSize: 14,
                      fontWeight: FontWeight.w500,
                        ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
        onChanged: (driverId) {
          if (driverId != null) {
            final driver = drivers.firstWhere((d) => d.id == driverId);
            onDriverSelected(driver);
          }
        },
      ),
    );
  }
}
