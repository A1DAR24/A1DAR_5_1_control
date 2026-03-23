import 'package:control_5_1/core/error/failure.dart';
import 'package:control_5_1/data/animal_model.dart';
import 'package:dartz/dartz.dart';

abstract class AnimalRepository {
  Future<Either<Failure,  AnimalModel>> getImage();
}