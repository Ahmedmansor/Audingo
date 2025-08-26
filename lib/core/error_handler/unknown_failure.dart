import 'package:audingo/core/error_handler/failure.dart';
import 'package:audingo/localization/localization.dart';

class UnknownFailure implements Failure {
  const UnknownFailure();

  @override
  String get message => Localization.keys.unknownError;
}
