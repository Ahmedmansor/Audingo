import '../../constants/app_constant.dart';

extension NonNullString on String? {
  String get orEmpty => this ?? AppConstants.emptyString;
}
