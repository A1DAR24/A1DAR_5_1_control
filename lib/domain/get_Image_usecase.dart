import 'package:control_5_1/core/error/failure.dart';
import 'package:control_5_1/core/usecase/usecase.dart';
import 'package:control_5_1/data/animal_model.dart';
import 'package:control_5_1/domain/animal_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetImageUsecase extends UseCase<AnimalModel, NoParam> {
  final AnimalRepository repository;

  GetImageUsecase(this.repository);

  @override
  Future<Either<Failure, AnimalModel>> call(NoParam params) {
    return repository.getImage();
  }
}

class NoParam{}