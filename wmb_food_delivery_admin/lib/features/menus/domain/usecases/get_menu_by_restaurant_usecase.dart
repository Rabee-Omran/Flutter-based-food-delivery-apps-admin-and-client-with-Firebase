import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/menu_item.dart';
import '../repositories/menus_repository.dart';

class GetMenuByRestaurantUseCase extends UseCase<List<MenuItem>, String> {
  final MenusRepository repository;

  GetMenuByRestaurantUseCase(this.repository);

  @override
  Future<Either<Failure, List<MenuItem>>> call(String params) async {
    return await repository.getMenuByRestaurant(params);
  }
}
