//@GeneratedMicroModule;FeatureHomePackageModule;package:feature_home/src/di/injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;

import 'package:core/core.dart' as _i494;
import 'package:feature_home/src/data/datasources/home_remote_data_source.dart'
    as _i501;
import 'package:feature_home/src/data/repositories/home_repository_impl.dart'
    as _i670;
import 'package:feature_home/src/domain/repositories/home_repository.dart'
    as _i208;
import 'package:feature_home/src/domain/usecases/get_posts_use_case.dart'
    as _i771;
import 'package:feature_home/src/presentation/bloc/home/home_bloc.dart'
    as _i833;
import 'package:injectable/injectable.dart' as _i526;

class FeatureHomePackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    gh.lazySingleton<_i501.HomeRemoteDataSource>(
        () => _i501.HomeRemoteDataSourceImpl(gh<_i494.ApiClient>()));
    gh.lazySingleton<_i208.HomeRepository>(
        () => _i670.HomeRepositoryImpl(gh<_i501.HomeRemoteDataSource>()));
    gh.lazySingleton<_i771.GetPostsUseCase>(
        () => _i771.GetPostsUseCase(gh<_i208.HomeRepository>()));
    gh.factory<_i833.HomeBloc>(
        () => _i833.HomeBloc(gh<_i771.GetPostsUseCase>()));
  }
}
