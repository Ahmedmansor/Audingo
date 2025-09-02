import 'package:freezed_annotation/freezed_annotation.dart';

part 'real_voices.freezed.dart';

@freezed
class RealVoices with _$RealVoices {
  const factory RealVoices({
    required String name,
    required String sex,
    required String location,
  }) = _RealVoices;
}
