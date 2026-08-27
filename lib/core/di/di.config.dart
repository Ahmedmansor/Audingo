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
import '../../modules/aj_hoge/data/remote/aj_remote_data_source.dart' as _i641;
import '../../modules/aj_hoge/data/remote/aj_remote_data_source_impl.dart'
    as _i964;
import '../../modules/aj_hoge/data/repository/aj_repository_impl.dart' as _i29;
import '../../modules/aj_hoge/domain/repository/aj_repository.dart' as _i988;
import '../../modules/aj_hoge/domain/usecases/get_aj_episode_details_usecase.dart'
    as _i884;
import '../../modules/aj_hoge/domain/usecases/get_aj_episode_details_usecase_impl.dart'
    as _i989;
import '../../modules/aj_hoge/domain/usecases/get_aj_episodes_usecase.dart'
    as _i820;
import '../../modules/aj_hoge/domain/usecases/get_aj_episodes_usecase_impl.dart'
    as _i270;
import '../../modules/aj_hoge/domain/usecases/get_aj_section_subtitles_usecase.dart'
    as _i988;
import '../../modules/aj_hoge/domain/usecases/get_aj_section_subtitles_usecase_impl.dart'
    as _i785;
import '../../modules/aj_hoge/presentation/cubits/aj_episode_details_cubit.dart'
    as _i540;
import '../../modules/aj_hoge/presentation/cubits/aj_episodes_cubit.dart'
    as _i657;
import '../../modules/bottom_nav_bar/presentation/cubits/layout_cubit.dart'
    as _i636;
import '../../modules/home/data/remote/education_remote_data_source.dart'
    as _i857;
import '../../modules/home/data/remote/education_remote_data_source_impl.dart'
    as _i1061;
import '../../modules/home/data/repository/education_repository_impl.dart'
    as _i268;
import '../../modules/home/domain/repository/education_repository.dart'
    as _i1012;
import '../../modules/home/domain/usecases/get_education_item_by_id_usecase.dart'
    as _i742;
import '../../modules/home/domain/usecases/get_education_item_by_id_usecase_impl.dart'
    as _i373;
import '../../modules/home/domain/usecases/get_education_items_by_category_and_level_usecase.dart'
    as _i146;
import '../../modules/home/domain/usecases/get_education_items_by_category_and_level_usecase_impl.dart'
    as _i149;
import '../../modules/home/domain/usecases/get_education_items_by_category_usecase.dart'
    as _i209;
import '../../modules/home/domain/usecases/get_education_items_by_category_usecase_impl.dart'
    as _i807;
import '../../modules/home/domain/usecases/get_education_items_usecase.dart'
    as _i741;
import '../../modules/home/domain/usecases/get_education_items_usecase_impl.dart'
    as _i950;
import '../../modules/home/presentation/cubits/filtered_content_cubit.dart'
    as _i762;
import '../../modules/home/presentation/cubits/home_cubit.dart' as _i1043;
import '../../modules/listen/data/remote/subtitle_remote_data_source.dart'
    as _i457;
import '../../modules/listen/data/remote/subtitle_remote_data_source_impl.dart'
    as _i324;
import '../../modules/listen/data/repository/subtitle_repository_impl.dart'
    as _i790;
import '../../modules/listen/domain/repository/subtitle_repository.dart'
    as _i825;
import '../../modules/listen/domain/usecases/get_subtitles_usecase.dart'
    as _i604;
import '../../modules/listen/domain/usecases/get_subtitles_usecase_impl.dart'
    as _i104;
import '../../modules/listen/presentation/cubits/listen_cubit.dart' as _i452;
import '../../modules/quiz/data/remote/quiz_remote_data_source.dart' as _i511;
import '../../modules/quiz/data/remote/quiz_remote_data_source_impl.dart'
    as _i837;
import '../../modules/quiz/data/repository/quiz_repository_impl.dart' as _i907;
import '../../modules/quiz/domain/repository/quiz_repository.dart' as _i230;
import '../../modules/quiz/domain/usecases/get_episode_quiz_words_usecase.dart'
    as _i659;
import '../../modules/quiz/presentation/cubits/quiz_cubit.dart' as _i265;
import '../../modules/settings/data/local_data_source/settings_local_data_source.dart'
    as _i256;
import '../../modules/settings/data/local_data_source/settings_local_data_source_impl.dart'
    as _i507;
import '../../modules/settings/data/repository/settings_repository_impl.dart'
    as _i610;
import '../../modules/settings/domain/repository/settings_repository.dart'
    as _i803;
import '../../modules/settings/domain/usecase/load_settings_usecase.dart'
    as _i767;
import '../../modules/settings/domain/usecase/load_settings_usecase_impl.dart'
    as _i439;
import '../../modules/settings/domain/usecase/set_voice_usecase.dart' as _i871;
import '../../modules/settings/domain/usecase/set_voice_usecase_impl.dart'
    as _i435;
import '../../modules/settings/presentation/cubit/settings_cubit.dart' as _i668;
import '../../modules/theme/presentation/cubit/theme_cubit.dart' as _i896;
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
import '../tts/dynamic_voice_discovery_service.dart' as _i395;
import '../tts/flutter_tts.dart' as _i202;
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
  await gh.factoryAsync<_i202.TtsService>(
    () => registerModule.ttsService,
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
  gh.factory<_i457.SubtitleRemoteDataSource>(
      () => _i324.SubtitleRemoteDataSourceImpl(gh<_i454.SupabaseClient>()));
  gh.factory<_i453.DeviceUserInfoRepository>(
      () => _i110.DeviceUserInfoRepositoryImpl(gh<_i268.AppPrefs>()));
  gh.factory<_i256.SettingsLocalDataSource>(
      () => _i507.SettingsLocalDataSourceImpl(
            gh<_i268.AppPrefs>(),
            gh<_i202.TtsService>(),
          ));
  gh.factory<_i857.EducationRemoteDataSource>(
      () => _i1061.EducationRemoteDataSourceImpl(gh<_i454.SupabaseClient>()));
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
  gh.lazySingleton<_i641.IAjRemoteDataSource>(
      () => _i964.AjRemoteDataSourceImpl(gh<_i454.SupabaseClient>()));
  gh.factory<_i803.SettingsRepository>(() => _i610.SettingsRepositoryImpl(
        gh<_i256.SettingsLocalDataSource>(),
        gh<_i202.TtsService>(),
      ));
  gh.factory<_i511.QuizRemoteDataSource>(
      () => _i837.QuizRemoteDataSourceImpl(gh<_i454.SupabaseClient>()));
  gh.factory<_i145.ImageUploadService>(
      () => _i145.ImageUploadService(gh<_i454.SupabaseClient>()));
  gh.factory<_i825.SubtitleRepository>(
      () => _i790.SubtitleRepositoryImpl(gh<_i457.SubtitleRemoteDataSource>()));
  gh.factory<_i767.LoadSettingsUsecase>(() => _i439.LoadSettingsUsecaseImpl(
        gh<_i803.SettingsRepository>(),
        gh<_i202.TtsService>(),
      ));
  gh.factory<_i896.ThemeCubit>(() => _i896.ThemeCubit(gh<_i268.AppPrefs>()));
  gh.factory<_i1012.EducationRepository>(() =>
      _i268.EducationRepositoryImpl(gh<_i857.EducationRemoteDataSource>()));
  gh.factory<_i530.StorageService>(
      () => _i491.StorageServiceImpl(gh<_i97.SupabaseStorageBucket>()));
  gh.singleton<_i395.DynamicVoiceDiscoveryService>(
      () => _i395.DynamicVoiceDiscoveryService(gh<_i202.TtsService>()));
  gh.lazySingleton<_i988.IAjRepository>(
      () => _i29.AjRepositoryImpl(gh<_i641.IAjRemoteDataSource>()));
  gh.factory<_i741.GetEducationItemsUsecase>(() =>
      _i950.GetEducationItemsUsecaseImpl(gh<_i1012.EducationRepository>()));
  gh.factory<_i248.PdfService>(
      () => _i248.PdfService(gh<_i97.SupabaseStorageBucket>()));
  gh.factory<_i209.GetEducationItemsByCategoryUseCase>(() =>
      _i807.GetEducationItemsByCategoryUseCaseImpl(
          gh<_i1012.EducationRepository>()));
  gh.factory<_i230.QuizRepository>(
      () => _i907.QuizRepositoryImpl(gh<_i511.QuizRemoteDataSource>()));
  gh.factory<_i1043.HomeCubit>(
      () => _i1043.HomeCubit(gh<_i741.GetEducationItemsUsecase>()));
  gh.factory<_i871.SetVoiceUsecase>(
      () => _i435.SetVoiceUsecaseImpl(gh<_i803.SettingsRepository>()));
  gh.factory<_i146.GetEducationItemsByCategoryAndLevelUseCase>(() =>
      _i149.GetEducationItemsByCategoryAndLevelUseCaseImpl(
          gh<_i1012.EducationRepository>()));
  gh.factory<_i742.GetEducationItemByIdUsecase>(() =>
      _i373.GetEducationItemByIdUsecaseImpl(gh<_i1012.EducationRepository>()));
  gh.factory<_i820.GetAjEpisodesUsecase>(
      () => _i270.GetAjEpisodesUsecaseImpl(gh<_i988.IAjRepository>()));
  gh.factory<_i884.GetAjEpisodeDetailsUsecase>(
      () => _i989.GetAjEpisodeDetailsUsecaseImpl(gh<_i988.IAjRepository>()));
  gh.factory<_i668.SettingsCubit>(() => _i668.SettingsCubit(
        gh<_i767.LoadSettingsUsecase>(),
        gh<_i871.SetVoiceUsecase>(),
        gh<_i803.SettingsRepository>(),
      ));
  gh.factory<_i659.GetEpisodeQuizWordsUseCase>(
      () => _i659.GetEpisodeQuizWordsUseCase(gh<_i230.QuizRepository>()));
  gh.factory<_i657.AjEpisodesCubit>(
      () => _i657.AjEpisodesCubit(gh<_i820.GetAjEpisodesUsecase>()));
  gh.factory<_i762.FilteredContentCubit>(() => _i762.FilteredContentCubit(
      gh<_i146.GetEducationItemsByCategoryAndLevelUseCase>()));
  gh.factory<_i988.GetAjSectionSubtitlesUsecase>(
      () => _i785.GetAjSectionSubtitlesUsecaseImpl(gh<_i988.IAjRepository>()));
  gh.factory<_i540.AjEpisodeDetailsCubit>(() =>
      _i540.AjEpisodeDetailsCubit(gh<_i884.GetAjEpisodeDetailsUsecase>()));
  gh.factory<_i604.GetSubtitlesUsecase>(() => _i104.GetSubtitlesUsecaseImpl(
        gh<_i825.SubtitleRepository>(),
        gh<_i988.GetAjSectionSubtitlesUsecase>(),
      ));
  gh.factory<_i265.QuizCubit>(
      () => _i265.QuizCubit(gh<_i659.GetEpisodeQuizWordsUseCase>()));
  gh.factory<_i452.ListenCubit>(
      () => _i452.ListenCubit(gh<_i604.GetSubtitlesUsecase>()));
  return getIt;
}

class _$RegisterModule extends _i291.RegisterModule {}
