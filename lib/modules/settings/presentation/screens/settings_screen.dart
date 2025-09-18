import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/common/widgets/components/screen_app_bar.dart';
import 'package:audingo/common/widgets/loading/loading_animation.dart';
import 'package:audingo/localization/localization.dart';
import 'package:audingo/modules/settings/presentation/cubit/settings_cubit.dart';
import 'package:audingo/modules/settings/presentation/cubit/settings_state.dart';
import 'package:audingo/modules/settings/presentation/widgets/settings_item.dart';
import 'package:audingo/modules/settings/presentation/widgets/voice_item_builder.dart';
import 'package:audingo/modules/theme/presentation/cubit/theme_cubit.dart';
import 'package:audingo/modules/theme/presentation/cubit/theme_state.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ScreenAppBar(
        Localization.keys.settings,
        isCenterTitle: false,
        hasElevation: true,
      ),
      body: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: ListView(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      SettingsItem(
                        text:  Localization.keys.voices,
                        icon: Icons.mic,
                        widget: state.isVoiceChanging
                            ? LoadingIndicatorWidget(
                                backgroundColor: Theme.of(context).cardColor,
                                color: AppColors.primary,
                              )
                            : const Icon(
                                Icons.chevron_right,
                                color: AppColors.primary,
                              ),
                        onTap: state.isVoiceChanging
                            ? null
                            : () => _showVoicesBottomSheet(context,
                                state.voiceMappings, state.selectedVoiceIndex),
                      ),
                      const Divider(height: 1),
                      BlocBuilder<ThemeCubit, ThemeState>(
                        builder: (context, themeState) {
                          return SettingsItem(
                            text: Localization.keys.darkMode,
                            icon: Icons.lightbulb_outline,
                            widget: themeState.isChanging
                                ? LoadingIndicatorWidget(
                                    backgroundColor:
                                        Theme.of(context).cardColor,
                                    color: AppColors.primary,
                                  )
                                : Switch(
                                    value: themeState.isDarkMode,
                                    onChanged: (value) {
                                      context.read<ThemeCubit>().toggleTheme();
                                    },
                                    activeColor: AppColors.primary,
                                  ),
                            onTap: null,
                          );
                        },
                      ),
                    ],
                  ),
                ),
                if (state.errorMessage != null)
                  Container(
                    margin: const EdgeInsets.only(top: 16),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color:
                          Theme.of(context).colorScheme.error.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: Theme.of(context)
                            .colorScheme
                            .error
                            .withOpacity(0.3),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.error_outline,
                          color: Theme.of(context).colorScheme.error,
                          size: 20,
                        ),
                        Gaps.dp8,
                        Expanded(
                          child: Text(
                            state.errorMessage!,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.error,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _showVoicesBottomSheet(BuildContext context, List<dynamic> voiceMappings,
      int? selectedVoiceIndex) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: Theme.of(context).dividerColor,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  Localization.keys.selectVoice,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
              Gaps.dp20,
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  separatorBuilder: (context, index) => Divider(
                    height: 1,
                    color: Theme.of(context).dividerColor,
                  ),
                  itemCount: voiceMappings.length,
                  itemBuilder: (context, index) {
                    return VoiceItemBuilder(
                      index: index,
                      voiceMapping: voiceMappings[index],
                      isSelected: selectedVoiceIndex == index,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
