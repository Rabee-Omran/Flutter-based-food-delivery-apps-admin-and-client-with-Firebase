import '../../domain/entities/driver_info.dart';

class DriverInfoModel extends DriverInfo {
  const DriverInfoModel({
    super.id,
    super.name,
    super.phone,
    super.lat,
    super.lng,
  });

  factory DriverInfoModel.fromJson(Map<String, dynamic> json) {
    return DriverInfoModel(
      id: json['id'] as String?,
      name: json['name'] as String?,
      phone: json['phone'] as String?,
      lat: (json['lat'] as num?)?.toDouble(),
      lng: (json['lng'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'phone': phone, 'lat': lat, 'lng': lng};
  }
}
