import 'package:audingo/core/error_handler/failure.dart';
import 'package:audingo/localization/localization.dart';

class FailedToUploadData implements Failure {
  const FailedToUploadData();

  @override
  String get message => Localization.keys.uploadFailed;
}
