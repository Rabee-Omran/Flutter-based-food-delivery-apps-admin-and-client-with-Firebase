import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/menu_item.dart';
import '../repositories/menus_repository.dart';

class AddMenuItemUseCase extends UseCase<void, MenuItem> {
  final MenusRepository repository;

  AddMenuItemUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(MenuItem params) async {
    return await repository.addMenuItem(params);
  }
}
