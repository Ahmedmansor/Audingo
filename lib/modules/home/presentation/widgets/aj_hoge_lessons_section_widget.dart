import 'package:audingo/app/navigation/routes.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/localization/localization.dart';
import 'package:audingo/modules/aj_hoge/domain/entities/aj_episode.dart';
import 'package:audingo/modules/aj_hoge/presentation/cubits/aj_episodes_cubit.dart';
import 'package:audingo/modules/aj_hoge/presentation/cubits/aj_episodes_state.dart';
import 'package:audingo/modules/home/presentation/widgets/title_and_see_all_bar_widget.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AjHogeLessonsSectionWidget extends StatelessWidget {
  const AjHogeLessonsSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TitleAndSeeAllBarWidget(
          title: Localization.keys.ajHogeLessons,
          onTap: () => AjEpisodesRoute().push(context),
        ),
        const SizedBox(height: 16),
        BlocBuilder<AjEpisodesCubit, AjEpisodesState>(
          builder: (context, state) {
            return state.when(
              initial: () => _buildLoadingWidget(),
              loading: () => _buildLoadingWidget(),
              error: (_) => _buildEmptyWidget(isArabic),
              loaded: (episodes) {
                if (episodes.isEmpty) {
                  return _buildEmptyWidget(isArabic);
                }

                return Container(
                  decoration: BoxDecoration(
                    color: AppColors.darkGreyDark,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      for (int i = 0; i < episodes.length; i++) ...[
                        _AjHogeEpisodeItemWidget(
                          episode: episodes[i],
                          onTap: () => const AjEpisodesRoute().push(context),
                        ),
                        if (i < episodes.length - 1)
                          Padding(
                            padding: const EdgeInsets.only(left: 74),
                            child: Divider(
                              color:
                                  AppColors.darkGreyLight.withValues(alpha: 0.4),
                              height: 1,
                            ),
                          ),
                      ],
                    ],
                  ),
                );
              },
            );
          },
        ),
      ],
    );
  }

  Widget _buildLoadingWidget() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 24),
      decoration: BoxDecoration(
        color: AppColors.darkGreyDark,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Center(
        child: SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(
            color: AppColors.primary,
            strokeWidth: 2,
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyWidget(bool isArabic) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
      decoration: BoxDecoration(
        color: AppColors.darkGreyDark,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.darkGreyLight.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.darkGreyLight.withValues(alpha: 0.5),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.podcasts_rounded,
              size: 30,
              color: AppColors.mediumGray,
            ),
          ),
          Gaps.dp12,
          Text(
            isArabic
                ? 'لا توجد دروس متاحة حالياً'
                : 'No AJ Hoge lessons available right now',
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppColors.white,
            ),
            textAlign: TextAlign.center,
          ),
          Gaps.dp6,
          Text(
            isArabic
                ? 'سيتم إضافة دروس ومحادثات جديدة قريباً'
                : 'New lessons and stories will be added soon',
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 12,
              color: AppColors.mediumGray,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _AjHogeEpisodeItemWidget extends StatelessWidget {
  const _AjHogeEpisodeItemWidget({
    required this.episode,
    required this.onTap,
  });

  final AjEpisode episode;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          // Avatar thumbnail
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.darkGreyLight,
              border: Border.all(
                color: AppColors.darkGreyLighter,
                width: 1,
              ),
            ),
            child: const Icon(
              Icons.person_rounded,
              color: AppColors.offWhiteLightGrey,
              size: 26,
            ),
          ),
          const SizedBox(width: 14),
          // Title + level tag
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  episode.title,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.white,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 5),
                if (episode.levelTag != null)
                  Row(
                    children: [
                      const Icon(
                        Icons.signal_cellular_alt_rounded,
                        size: 13,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        episode.levelTag!,
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 12,
                          color: AppColors.primary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
          // Orange play button
          GestureDetector(
            onTap: onTap,
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.4),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(
                Icons.play_arrow_rounded,
                color: AppColors.white,
                size: 22,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

