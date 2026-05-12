// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:connectivity_plus/connectivity_plus.dart' as _i895;
import 'package:dio/dio.dart' as _i361;
import 'package:feature_auth/feature_auth.dart' as _i277;
import 'package:feature_home/feature_home.dart' as _i545;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../network/api_client.dart' as _i557;
import '../network/dio_client.dart' as _i667;
import '../network/interceptors/auth_interceptor.dart' as _i745;
import '../network/interceptors/connectivity_interceptor.dart' as _i693;
import '../network/interceptors/error_interceptor.dart' as _i511;
import '../storage/local_storage.dart' as _i329;
import '../storage/secure_storage.dart' as _i619;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    await _i277.FeatureAuthPackageModule().init(gh);
    await _i545.FeatureHomePackageModule().init(gh);
    final sharedPreferencesModule = _$SharedPreferencesModule();
    final connectivityModule = _$ConnectivityModule();
    final secureStorageModule = _$SecureStorageModule();
    final networkModule = _$NetworkModule();
    await gh.singletonAsync<_i460.SharedPreferences>(
      () => sharedPreferencesModule.sharedPreferences,
      preResolve: true,
    );
    gh.lazySingleton<_i895.Connectivity>(() => connectivityModule.connectivity);
    gh.lazySingleton<_i511.ErrorInterceptor>(() => _i511.ErrorInterceptor());
    gh.lazySingleton<_i558.FlutterSecureStorage>(
        () => secureStorageModule.secureStorage);
    gh.lazySingleton<_i619.SecureStorage>(
        () => _i619.SecureStorage(gh<_i558.FlutterSecureStorage>()));
    gh.lazySingleton<_i693.ConnectivityInterceptor>(
        () => _i693.ConnectivityInterceptor(gh<_i895.Connectivity>()));
    gh.lazySingleton<_i329.LocalStorage>(
        () => _i329.LocalStorage(gh<_i460.SharedPreferences>()));
    gh.lazySingleton<_i745.AuthInterceptor>(
        () => _i745.AuthInterceptor(gh<_i619.SecureStorage>()));
    gh.singleton<_i361.Dio>(() => networkModule.dio(
          gh<_i745.AuthInterceptor>(),
          gh<_i511.ErrorInterceptor>(),
          gh<_i693.ConnectivityInterceptor>(),
        ));
    gh.lazySingleton<_i557.ApiClient>(() => _i557.ApiClient(gh<_i361.Dio>()));
    return this;
  }
}

class _$SharedPreferencesModule extends _i329.SharedPreferencesModule {}

class _$ConnectivityModule extends _i693.ConnectivityModule {}

class _$SecureStorageModule extends _i619.SecureStorageModule {}

class _$NetworkModule extends _i667.NetworkModule {}
