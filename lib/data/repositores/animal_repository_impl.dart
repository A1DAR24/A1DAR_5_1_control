
import 'package:control_5_1/core/error/failure.dart';
import 'package:control_5_1/data/animal_model.dart';
import 'package:control_5_1/data/data_sours/api_service.dart';
import 'package:control_5_1/domain/animal_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AnimalRepository)
class AnimalRepositoryImpl implements AnimalRepository {
  AnimalRepositoryImpl({required this.apiService});

  final ApiService apiService;


  @override
  Future<Either<Failure, AnimalModel>> getImage() async{
    try{
      final list = await apiService.getImage();
      return Right(list);
    }on DioException catch(e){
      return Left(ServerFailure(message: e.response?.data['message'] ?? "Server error" ));
    }catch(e){
      return Left(UnImplementedFailure(message: e.toString()));
    }
  }
  

  
}