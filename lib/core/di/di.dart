import 'package:audingo/core/config/app_config.dart';
import 'package:audingo/core/config/environment.dart';
import 'package:audingo/core/supabase/supabase_service.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import 'di.config.dart';

late GetIt getIt;

@InjectableInit(
  initializerName: 'init', // default
  preferRelativeImports: true, // default
  asExtension: false, // default
)
Future<void> configureDependencies() async {
  await EnvironmentFactory.initialize();

  await SupabaseService(AppConfig()).initialize();

  getIt = await init(GetIt.instance);

  return;
}
