import 'package:injectable/injectable.dart';
import 'package:audingo/adapters/app_shared_preferences.dart';
import 'package:audingo/core/typedefs/typedefs.dart';

import '../../domain/model/device_user_info.dart';
import '../../domain/repository/device_use_info.dart';

@Injectable(as: DeviceUserInfoRepository)
class DeviceUserInfoRepositoryImpl extends DeviceUserInfoRepository {
  final AppPrefs preferences;

  DeviceUserInfoRepositoryImpl(this.preferences);

  @override
  Result<DeviceUserInfo> getDeviceUserInfo() async {
    throw UnimplementedError();
  }
}
