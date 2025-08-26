import 'package:injectable/injectable.dart';
import 'package:audingo/core/config/app_config.dart';
import 'package:audingo/core/supabase/supabase_storage_paths.dart';

@singleton
class SupabaseStorageBucket {
  final AppConfig _appConfig;

  SupabaseStorageBucket(this._appConfig);

  SupabaseBucket get profile => SupabaseBucket(
      SupabaseStoragePaths.profile, _appConfig.config.supabaseStorageUrl);

  SupabaseBucket get cover => SupabaseBucket(
      SupabaseStoragePaths.cover, _appConfig.config.supabaseStorageUrl);

  SupabaseBucket get certificate => SupabaseBucket(
      SupabaseStoragePaths.certificate, _appConfig.config.supabaseStorageUrl);

  SupabaseBucket get venuePhotos => SupabaseBucket(
      SupabaseStoragePaths.venuePhotos, _appConfig.config.supabaseStorageUrl);

  SupabaseBucket get userIdentity => SupabaseBucket(
      SupabaseStoragePaths.userIdentity, _appConfig.config.supabaseStorageUrl);

  ConfigBucket get config => ConfigBucket(_appConfig.config.supabaseStorageUrl);

  IconsBucket get icons => IconsBucket(_appConfig.config.supabaseStorageUrl);
}

class SupabaseBucket {
  final String _baseUrl;
  final String name;

  SupabaseBucket(this.name, this._baseUrl);

  String get url => '$_baseUrl/$name';
}

class IconsBucket extends SupabaseBucket {
  IconsBucket(String baseUrl)
      : super(
          SupabaseStoragePaths.icons,
          baseUrl,
        );

  String get anonymousAvatar => '$url/png/anonymous_avatar.png';

  String get anonymousCover => '$url/jpg/anonymous_cover.png';
}

class ConfigBucket extends SupabaseBucket {
  ConfigBucket(String baseUrl)
      : super(
          SupabaseStoragePaths.config,
          baseUrl,
        );

  String get appConfig => '$url/app_config.json';

  String get termsAndConditions => '$url/terms-and-conditions.pdf';
}
