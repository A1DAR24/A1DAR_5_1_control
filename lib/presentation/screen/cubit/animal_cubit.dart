import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:control_5_1/domain/get_Image_usecase.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';

part 'animal_state.dart';

@injectable
class AnimalCubit extends Cubit<AnimalState> {
  final GetImageUsecase _getImageUsecase;
  AnimalCubit(GetImageUsecase getImageUsecase) : _getImageUsecase = getImageUsecase, super(AnimalInitial()) ;

  void getImage() async {
    emit(LoadingState());
    final either = await _getImageUsecase.call(NoParam());
    either.fold(
      (failure) => emit(ErrorState(failure.message)),
      (response) => emit(SuccesState(response.image)),
    );
  }
}
