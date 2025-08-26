import 'package:audingo/core/error_handler/failure.dart';
import 'package:audingo/localization/localization.dart';

class FailedToLoadData implements Failure {
  const FailedToLoadData();

  @override
  String get message => Localization.keys.failedToLoadData;
}
