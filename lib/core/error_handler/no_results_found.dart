import 'package:audingo/core/error_handler/failure.dart';
import 'package:audingo/localization/localization.dart';

class NoResultsFound implements Failure {
  const NoResultsFound();

  @override
  String get message => Localization.keys.noResultsFound;
}
