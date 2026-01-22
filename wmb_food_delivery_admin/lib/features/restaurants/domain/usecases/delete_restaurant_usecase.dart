import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../repositories/restaurants_repository.dart';

class DeleteRestaurantUseCase implements UseCase<Unit, String> {
  final RestaurantsRepository repository;

  DeleteRestaurantUseCase(this.repository);

  @override
  Future<Either<Failure, Unit>> call(String id) async {
    return await repository.deleteRestaurant(id);
  }
}
