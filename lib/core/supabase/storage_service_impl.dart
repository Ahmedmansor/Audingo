import 'package:injectable/injectable.dart';
import 'package:audingo/core/network/dio/services/supabase_storage_bucket.dart';
import 'package:audingo/core/supabase/storage_service.dart';

@Injectable(as: StorageService)
class StorageServiceImpl implements StorageService {
  final SupabaseStorageBucket _supabaseStorageBucket;

  StorageServiceImpl(this._supabaseStorageBucket);

  @override
  String getProfilePicUrl(String userId) =>
      '${_supabaseStorageBucket.profile.url}//$userId.jpg';

  @override
  String getCoverPicUrl(String userId) =>
      '${_supabaseStorageBucket.cover.url}//$userId.jpg';
}
