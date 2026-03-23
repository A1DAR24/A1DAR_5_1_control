import 'package:control_5_1/app/di/inject_model.dart';
import 'package:control_5_1/presentation/screen/cubit/animal_cubit.dart';
import 'package:control_5_1/presentation/screen/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  configureDependencies(); 
  
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BlocProvider(
        create: (context) => getIt<AnimalCubit>()..getImage(),
        child: HomePage(),
      ),
    ),
  );
}