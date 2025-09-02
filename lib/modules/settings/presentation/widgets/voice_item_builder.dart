import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/modules/settings/domain/entity/voice_mapping.dart';
import 'package:audingo/modules/settings/presentation/cubit/settings_cubit.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class VoiceItemBuilder extends StatelessWidget {
  final int index;
  final VoiceMapping voiceMapping;
  final bool isSelected;

  const VoiceItemBuilder({
    super.key,
    required this.index,
    required this.voiceMapping,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          context.read<SettingsCubit>().setVoice(voiceMapping.ttsVoice, index);
          Navigator.of(context).pop();
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      voiceMapping.displayName,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    Gaps.dp4,
                    Row(
                      children: [
                        _VoicePropertyChip(
                          text: voiceMapping.gender,
                        ),
                        Gaps.dp8,
                        _VoicePropertyChip(
                          text: voiceMapping.location,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  Icon(
                    Icons.check_circle,
                    color: isSelected ? AppColors.primary : Colors.transparent,
                    size: 24,
                  ),
                  Gaps.dp8,
                  IconButton(
                    onPressed: () {
                      context
                          .read<SettingsCubit>()
                          .setVoice(voiceMapping.ttsVoice, index);
                      context.read<SettingsCubit>().setSpeed(0.5);
                      context.read<SettingsCubit>().speak(
                          'Hello, this is a test of ${voiceMapping.displayName} voice.');
                    },
                    icon: const Icon(Icons.record_voice_over_outlined),
                    color: AppColors.primary,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _VoicePropertyChip extends StatelessWidget {
  final String text;

  const _VoicePropertyChip({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 8),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.primary.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Text(
        text,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w500,
            ),
      ),
    );
  }
}
