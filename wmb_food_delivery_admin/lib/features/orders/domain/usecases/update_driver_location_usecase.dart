import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../repositories/orders_repository.dart';

class UpdateDriverLocationUseCase {
  final OrdersRepository repository;

  UpdateDriverLocationUseCase(this.repository);

  Future<Either<Failure, void>> call(UpdateDriverLocationParams params) async {
    return await repository.updateDriverLocation(
      params.orderId,
      params.lat,
      params.lng,
    );
  }
}

class UpdateDriverLocationParams extends Equatable {
  final String orderId;
  final double lat;
  final double lng;

  const UpdateDriverLocationParams({
    required this.orderId,
    required this.lat,
    required this.lng,
  });

  @override
  List<Object?> get props => [orderId, lat, lng];
}
