import 'package:audingo/core/feature/device_user_info/domain/model/device_user_info.dart';
import 'package:audingo/core/typedefs/typedefs.dart';


abstract class DeviceUserInfoRepository {
  Result<DeviceUserInfo> getDeviceUserInfo();
}
