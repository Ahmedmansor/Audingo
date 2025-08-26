import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart' show immutable;
import 'package:audingo/core/error_handler/faild_to_upload_data.dart';
import 'package:audingo/core/error_handler/failed_to_load_data.dart';
import 'package:audingo/core/error_handler/no_internet_connection.dart';
import 'package:audingo/core/error_handler/no_results_found.dart';
import 'package:audingo/core/error_handler/unknown_failure.dart';

/// The main app Failure used across the app
///
/// using [Equatable] cases everyone implement the class to override props argument
@immutable
class Failure implements Exception {
  final String message;

  const Failure(this.message);

  static const Failure unknown = UnknownFailure();
  static const Failure failedToLoadData = FailedToLoadData();
  static const Failure noResultsFound = NoResultsFound();
  static const Failure noInternetConnection = NoInternetConnection();
  static const Failure failedToUploadData = FailedToUploadData();

  @override
  toString() => message;

  @override
  bool operator ==(covariant Failure other) {
    return message == other.message;
  }

  @override
  int get hashCode => message.hashCode;
}
