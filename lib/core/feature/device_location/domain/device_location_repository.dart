import 'package:geolocator/geolocator.dart';
import 'package:audingo/core/typedefs/typedefs.dart';

abstract class DeviceLocationController {
  Future<LocationPermission> requestPermission();

  Future<bool> hasPermission();

  Future<bool> isLocationServiceEnabled();

  Result<Position> requestLocation();
}
