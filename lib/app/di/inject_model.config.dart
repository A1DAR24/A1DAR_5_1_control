// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../data/data_sours/api_service.dart' as _i344;
import '../../data/repositores/animal_repository_impl.dart' as _i417;
import '../../domain/animal_repository.dart' as _i193;
import '../../domain/get_Image_usecase.dart' as _i235;
import '../../presentation/screen/cubit/animal_cubit.dart' as _i930;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i344.ApiService>(() => _i344.ApiService());
    gh.lazySingleton<_i193.AnimalRepository>(
      () => _i417.AnimalRepositoryImpl(apiService: gh<_i344.ApiService>()),
    );
    gh.lazySingleton<_i235.GetImageUsecase>(
      () => _i235.GetImageUsecase(gh<_i193.AnimalRepository>()),
    );
    gh.factory<_i930.AnimalCubit>(
      () => _i930.AnimalCubit(gh<_i235.GetImageUsecase>()),
    );
    return this;
  }
}
