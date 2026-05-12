import 'package:feature_auth/feature_auth.dart';
import 'package:feature_home/feature_home.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'injection.config.dart';

final GetIt getIt = GetIt.instance;

@InjectableInit(
    initializerName: 'init',
    preferRelativeImports: true,
    asExtension: true,
    externalPackageModulesBefore: [
      const ExternalModule(FeatureAuthPackageModule),
      const ExternalModule(FeatureHomePackageModule),
    ])
Future<void> configureDependencies(
    {String environment = Environment.prod}) async {
  await getIt.init(environment: environment);
}
