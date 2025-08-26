// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

import '../../adapters/app_shared_preferences.dart' as _i268;
import '../../adapters/image_compression_service.dart' as _i833;
import '../../adapters/image_cropper_service.dart' as _i159;
import '../../common/models/filter_item_mapper.dart' as _i175;
import '../../modules/bottom_nav_bar/presentation/cubits/layout_cubit.dart'
    as _i636;
import '../config/app_config.dart' as _i650;
import '../feature/device_location/data/device_location_repository_impl.dart'
    as _i805;
import '../feature/device_location/domain/device_location_repository.dart'
    as _i376;
import '../feature/device_user_info/data/repository/device_user_info_rpository_impl.dart'
    as _i110;
import '../feature/device_user_info/domain/repository/device_use_info.dart'
    as _i453;
import '../network/config/network_config.dart' as _i613;
import '../network/config/network_config_interface.dart' as _i1060;
import '../network/dio/services/supabase_storage_bucket.dart' as _i97;
import '../network/dio/supabase_dio_client.dart' as _i207;
import '../supabase/image_upload_service.dart' as _i145;
import '../supabase/pdf_service.dart' as _i248;
import '../supabase/storage_service.dart' as _i530;
import '../supabase/storage_service_impl.dart' as _i491;
import '../supabase/supabase_service.dart' as _i716;
import '../utils/text_formatter.dart' as _i428;
import '../utils/text_formatter_interface.dart' as _i692;
import 'register_module.dart' as _i291;

// initializes the registration of main-scope dependencies inside of GetIt
Future<_i174.GetIt> init(
  _i174.GetIt getIt, {
  String? environment,
  _i526.EnvironmentFilter? environmentFilter,
}) async {
  final gh = _i526.GetItHelper(
    getIt,
    environment,
    environmentFilter,
  );
  final registerModule = _$RegisterModule();
  gh.factory<_i833.ImageCompressionService>(
      () => _i833.ImageCompressionService());
  gh.factory<_i159.ImageCropperService>(() => _i159.ImageCropperService());
  await gh.factoryAsync<_i460.SharedPreferences>(
    () => registerModule.sharedPreferences,
    preResolve: true,
  );
  gh.factory<_i636.LayoutCubit>(() => _i636.LayoutCubit());
  gh.singleton<_i268.AppPrefs>(() => _i268.AppPrefs());
  gh.singleton<_i650.AppConfig>(() => registerModule.appConfig);
  gh.singleton<_i1060.NetworkConfigInterface>(
      () => registerModule.networkConfig);
  gh.singleton<_i716.SupabaseService>(() => registerModule.supabaseService);
  gh.singleton<_i454.Supabase>(() => registerModule.supabase);
  gh.lazySingleton<_i454.SupabaseClient>(() => registerModule.supabaseClient);
  gh.factory<_i453.DeviceUserInfoRepository>(
      () => _i110.DeviceUserInfoRepositoryImpl(gh<_i268.AppPrefs>()));
  gh.singleton<_i613.NetworkConfig>(
      () => _i613.NetworkConfig(gh<_i650.AppConfig>()));
  gh.singleton<_i97.SupabaseStorageBucket>(
      () => _i97.SupabaseStorageBucket(gh<_i650.AppConfig>()));
  gh.singleton<_i692.TextFormatterInterface>(() => _i428.TextFormatter());
  gh.factory<_i376.DeviceLocationController>(
      () => _i805.DeviceLocationControllerImpl());
  gh.factory<_i207.SupabaseDioClient>(
      () => _i207.SupabaseDioClient(gh<_i1060.NetworkConfigInterface>()));
  gh.singleton<_i175.FilterItemMapper>(() => _i175.FilterItemMapperImpl());
  gh.factory<_i145.ImageUploadService>(
      () => _i145.ImageUploadService(gh<_i454.SupabaseClient>()));
  gh.factory<_i530.StorageService>(
      () => _i491.StorageServiceImpl(gh<_i97.SupabaseStorageBucket>()));
  gh.factory<_i248.PdfService>(
      () => _i248.PdfService(gh<_i97.SupabaseStorageBucket>()));
  return getIt;
}

class _$RegisterModule extends _i291.RegisterModule {}
