import 'package:fimber/fimber.dart';
import 'package:geolocator/geolocator.dart';
import 'package:injectable/injectable.dart';
import 'package:audingo/core/feature/device_location/domain/device_location_repository.dart';
import 'package:audingo/core/feature/device_location/failures/device_location_failures.dart';
import 'package:audingo/core/typedefs/base_usecase.dart';

@Injectable(as: DeviceLocationController)
class DeviceLocationControllerImpl implements DeviceLocationController {
  static const _locationTimeout = Duration(seconds: 8);

  DeviceLocationControllerImpl();

  @override
  Future<LocationPermission> requestPermission() async {
    final status = await Geolocator.requestPermission();

    return status;
  }

  @override
  Future<bool> hasPermission() async {
    final permissionStatus = await Geolocator.checkPermission();

    return permissionStatus == LocationPermission.always ||
        permissionStatus == LocationPermission.whileInUse;
  }

  @override
  Future<bool> isLocationServiceEnabled() async {
    return await Geolocator.isLocationServiceEnabled();
  }

  @override
  Result<Position> requestLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      bool permissionGranted = await hasPermission();

      if (!permissionGranted) {
        return const Left(LocationPermissionNotGrantedFailure());
      }

      if (!serviceEnabled) {
        return const Left(LocationServiceDisabledFailure());
      }

      final position = await Geolocator.getCurrentPosition().timeout(
        _locationTimeout,
      );

      return Right(position);
    } on Exception catch (e) {
      Fimber.e('Error getting current location: $e', ex: e);

      return const Left(UnableToGetTheCurrentLocationFailure());
    }
  }
}
