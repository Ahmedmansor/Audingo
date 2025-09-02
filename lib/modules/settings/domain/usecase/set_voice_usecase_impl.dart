import 'package:audingo/modules/settings/domain/repository/settings_repository.dart';
import 'package:audingo/modules/settings/domain/usecase/set_voice_usecase.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: SetVoiceUsecase)
class SetVoiceUsecaseImpl implements SetVoiceUsecase {
  final SettingsRepository _repository;

  SetVoiceUsecaseImpl(this._repository);

  @override
  Future<void> call(Map<dynamic, dynamic> voice, int index) async {
    await _repository.setVoice(voice, index);
  }
}
