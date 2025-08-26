import 'package:audingo/core/error_handler/failure.dart';

class LocationPermissionNotGrantedFailure extends Failure {
  const LocationPermissionNotGrantedFailure()
      : super('Location permission not granted');
}

class LocationServiceDisabledFailure extends Failure {
  const LocationServiceDisabledFailure() : super('Location service disabled');
}

class UnableToGetTheCurrentLocationFailure extends Failure {
  const UnableToGetTheCurrentLocationFailure()
      : super('Unable to get the current location');
}
