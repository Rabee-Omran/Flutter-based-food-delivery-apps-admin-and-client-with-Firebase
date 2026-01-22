import 'package:equatable/equatable.dart';

class DriverInfo extends Equatable {
  final String? id;
  final String? name;
  final String? phone;
  final double? lat;
  final double? lng;

  const DriverInfo({this.id, this.name, this.phone, this.lat, this.lng});

  @override
  List<Object?> get props => [id, name, phone, lat, lng];
}
