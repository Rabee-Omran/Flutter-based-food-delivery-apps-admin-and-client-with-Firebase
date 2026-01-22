import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/menu_item.dart';
import '../repositories/menus_repository.dart';

class UpdateMenuItemUseCase extends UseCase<void, MenuItem> {
  final MenusRepository repository;

  UpdateMenuItemUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(MenuItem params) async {
    return await repository.updateMenuItem(params);
  }
}
