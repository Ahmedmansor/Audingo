import 'package:audingo/core/error_handler/failure.dart';
import 'package:audingo/localization/localization.dart';

class NoInternetConnection implements Failure {
  const NoInternetConnection();

  @override
  String get message => Localization.keys.internetConnectionError;
}
