import 'package:control_5_1/app/di/inject_model.dart';
import 'package:control_5_1/presentation/screen/cubit/animal_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<AnimalCubit, AnimalState>(
          builder: (context, state) {
            if (state is SuccesState) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image.network(
                        state.image, 
                        height: 300, 
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () => context.read<AnimalCubit>().getImage(), 
                      child: const Text("Next Image"),
                    )
                  ],
                ),
              );
            }
            
            if (state is ErrorState) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Ошибка"),
                    ElevatedButton(
                      onPressed: () => context.read<AnimalCubit>().getImage(),
                      child: const Text("Try Again"),
                    ),
                  ],
                ),
              );
            }

            return const Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}