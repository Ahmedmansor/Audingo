import 'package:audingo/app/navigation/routes.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/localization/localization.dart';
import 'package:audingo/modules/home/presentation/widgets/title_and_see_all_bar_widget.dart';
import 'package:flutter/material.dart';

class AjHogeLessonsSectionWidget extends StatelessWidget {
  const AjHogeLessonsSectionWidget({super.key});

  static const _episodes = [
    _EpisodeData('Effortless English: Intro', '1h48m'),
    _EpisodeData('Powerful Speaking', '1h12m'),
    _EpisodeData('The Deep End', '58m'),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TitleAndSeeAllBarWidget(
          title: Localization.keys.ajHogeLessons,
          onTap: () => AjEpisodesRoute().push(context),
        ),
        const SizedBox(height: 16),
        // Episodes container card
        Container(
          decoration: BoxDecoration(
            color: AppColors.darkGreyDark,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              for (int i = 0; i < _episodes.length; i++) ...[
                _AjHogeLessonItemWidget(
                  episode: _episodes[i],
                  onTap: () => AjEpisodesRoute().push(context),
                ),
                if (i < _episodes.length - 1)
                  Padding(
                    padding: const EdgeInsets.only(left: 74),
                    child: Divider(
                      color: AppColors.darkGreyLight.withValues(alpha: 0.4),
                      height: 1,
                    ),
                  ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _EpisodeData {
  const _EpisodeData(this.title, this.duration);
  final String title;
  final String duration;
}

class _AjHogeLessonItemWidget extends StatelessWidget {
  const _AjHogeLessonItemWidget({
    required this.episode,
    required this.onTap,
  });

  final _EpisodeData episode;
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
          // Title + duration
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
                Row(
                  children: [
                    const Icon(
                      Icons.access_time_rounded,
                      size: 13,
                      color: AppColors.mediumGray,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      episode.duration,
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 12,
                        color: AppColors.mediumGray,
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
