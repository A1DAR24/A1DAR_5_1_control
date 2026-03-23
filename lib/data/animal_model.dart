

import 'package:json_annotation/json_annotation.dart';

part 'animal_model.g.dart';

@JsonSerializable()
class AnimalModel {
  AnimalModel({required this.image});

  @JsonKey(name: 'message')
  final String image;

  factory AnimalModel.fromJson(Map<String, dynamic> json) => _$AnimalModelFromJson(json);
}
