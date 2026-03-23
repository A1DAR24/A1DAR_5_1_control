import 'package:control_5_1/data/animal_model.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ApiService {
  Future<AnimalModel> getImage() async{
    final dio = Dio();
    final response = await dio.get("https://dog.ceo/api/breeds/image/random");
    final data = AnimalModel.fromJson(response.data);
    return data;
  }
}