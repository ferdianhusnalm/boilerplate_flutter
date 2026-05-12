//@GeneratedMicroModule;FeatureAuthPackageModule;package:feature_auth/src/di/injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;

import 'package:core/core.dart' as _i494;
import 'package:feature_auth/src/data/datasources/auth_remote_data_source.dart'
    as _i371;
import 'package:feature_auth/src/data/repositories/auth_repository_impl.dart'
    as _i953;
import 'package:feature_auth/src/domain/repositories/auth_repository.dart'
    as _i1063;
import 'package:feature_auth/src/domain/usecases/login_use_case.dart' as _i63;
import 'package:feature_auth/src/domain/usecases/logout_use_case.dart' as _i619;
import 'package:feature_auth/src/presentation/bloc/auth/auth_bloc.dart'
    as _i558;
import 'package:injectable/injectable.dart' as _i526;

class FeatureAuthPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    gh.lazySingleton<_i371.AuthRemoteDataSource>(
        () => _i371.AuthRemoteDataSourceImpl(gh<_i494.ApiClient>()));
    gh.lazySingleton<_i1063.AuthRepository>(() => _i953.AuthRepositoryImpl(
          gh<_i371.AuthRemoteDataSource>(),
          gh<_i494.SecureStorage>(),
          gh<_i494.LocalStorage>(),
        ));
    gh.lazySingleton<_i619.RegisterUseCase>(
        () => _i619.RegisterUseCase(gh<_i1063.AuthRepository>()));
    gh.lazySingleton<_i619.LogoutUseCase>(
        () => _i619.LogoutUseCase(gh<_i1063.AuthRepository>()));
    gh.lazySingleton<_i619.GetCurrentUserUseCase>(
        () => _i619.GetCurrentUserUseCase(gh<_i1063.AuthRepository>()));
    gh.lazySingleton<_i63.LoginUseCase>(
        () => _i63.LoginUseCase(gh<_i1063.AuthRepository>()));
    gh.factory<_i558.AuthBloc>(() => _i558.AuthBloc(
          gh<_i63.LoginUseCase>(),
          gh<_i619.LogoutUseCase>(),
          gh<_i619.GetCurrentUserUseCase>(),
          gh<_i619.RegisterUseCase>(),
        ));
  }
}
