import 'package:audingo/app/navigation/routes.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/localization/localization.dart';
import 'package:flutter/material.dart';

class AudioByLevelSectionWidget extends StatelessWidget {
  const AudioByLevelSectionWidget({super.key});

  List<_LevelData> _getLevels() => [
        _LevelData(
            Localization.keys.levelA1, Localization.keys.beginnerClips, 'A1'),
        _LevelData(Localization.keys.levelA2,
            Localization.keys.elementaryClips, 'A2'),
        _LevelData(
            Localization.keys.levelB1, Localization.keys.intermediate, 'B1'),
        _LevelData(Localization.keys.levelB2,
            Localization.keys.upperIntermediate, 'B2'),
      ];

  @override
  Widget build(BuildContext context) {
    final levels = _getLevels();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                Localization.keys.audioByLevel,
                style: const TextStyle(
                  fontFamily: 'DaggerSquare',
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.white,
                  letterSpacing: 0.3,
                ),
              ),
              GestureDetector(
                onTap: () =>
                    const LevelSelectionRoute(category: 'listening_time')
                        .push(context),
                child: Text(
                  Localization.keys.viewAll,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: levels.length,
            itemBuilder: (context, index) =>
                _LevelCardWidget(data: levels[index]),
          ),
        ),
      ],
    );
  }
}

class _LevelData {
  const _LevelData(
    this.label,
    this.subtitle,
    this.levelTag,
  );
  final String label;
  final String subtitle;
  final String levelTag;
  final String category = 'listening_time';
}

class _LevelCardWidget extends StatelessWidget {
  const _LevelCardWidget({required this.data});
  final _LevelData data;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FilteredContentRoute(
        category: data.category,
        levelTag: data.levelTag,
      ).push(context),
      child: Container(
        width: 148,
        margin: const EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.audioByLevelGradientStart,
              AppColors.audioByLevelGradientEnd,
            ],
          ),
          boxShadow: const [
            BoxShadow(
              color: AppColors.audioByLevelShadow,
              blurRadius: 14,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Icon + waveform area ────────────────────────────
                Expanded(
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const _AudioWaveWidget(
                            heights: [10.0, 18.0, 26.0, 16.0, 8.0]),
                        const SizedBox(width: 4),
                        Icon(
                          Icons.headphones_rounded,
                          size: 48,
                          color:
                              AppColors.darkGreyDarker.withValues(alpha: 0.75),
                        ),
                        const SizedBox(width: 4),
                        const _AudioWaveWidget(
                            heights: [8.0, 16.0, 26.0, 18.0, 10.0]),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                // ── Level label ─────────────────────────────────────
                Text(
                  data.label,
                  style: const TextStyle(
                    fontFamily: 'DaggerSquare',
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: AppColors.white,
                    letterSpacing: 0.2,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 3),
                Text(
                  data.subtitle,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 11,
                    color: AppColors.white.withValues(alpha: 0.82),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Decorative audio waveform bars
class _AudioWaveWidget extends StatelessWidget {
  const _AudioWaveWidget({required this.heights});
  final List<double> heights;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: heights
          .map(
            (h) => Container(
              width: 3,
              height: h,
              margin: const EdgeInsets.symmetric(horizontal: 1.5),
              decoration: BoxDecoration(
                color: AppColors.darkGreyDarker.withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          )
          .toList(),
    );
  }
}
