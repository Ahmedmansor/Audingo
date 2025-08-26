import 'package:flutter/services.dart';
import 'package:audingo/resources/app_regex.dart';
import 'package:audingo/resources/models/english_digits_formatter.dart';

abstract class AppTextInputFormatters {
  static final onlyCharactersWithSpace =
      FilteringTextInputFormatter.allow(AppRegex.onlyCharactersWithSpace);
  static final onlyCharacters =
      FilteringTextInputFormatter.allow(AppRegex.onlyCharacters);

  static final englishDigits = EnglishDigitsFormatter();
}
