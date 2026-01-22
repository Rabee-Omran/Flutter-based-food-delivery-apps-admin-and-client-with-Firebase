import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../repositories/menus_repository.dart';

class DeleteMenuItemUseCase extends UseCase<void, String> {
  final MenusRepository repository;

  DeleteMenuItemUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(String params) async {
    return await repository.deleteMenuItem(params);
  }
}
