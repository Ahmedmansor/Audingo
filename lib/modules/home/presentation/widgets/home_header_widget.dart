import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/common/widgets/svg_asset.dart';
import 'package:audingo/localization/localization.dart';
import 'package:audingo/resources/image_paths.dart';
import 'package:flutter/material.dart';

class HomeHeaderWidget extends StatelessWidget {
  const HomeHeaderWidget({
    super.key,
    this.userName = 'Alex',
    this.streakDays = 5,
  });

  final String userName;
  final int streakDays;

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return Localization.keys.goodMorning;
    if (hour < 17) return Localization.keys.goodAfternoon;
    return Localization.keys.goodEvening;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Row 1 : greeting + streak badge ─────────────────────────
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${_getGreeting()}, $userName',
                style: const TextStyle(
                  fontFamily: 'DaggerSquare',
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.white,
                  letterSpacing: 0.4,
                ),
              ),
              // Streak badge
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.darkGreyDark,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: AppColors.darkGreyLight,
                    width: 0.8,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('🔥', style: TextStyle(fontSize: 14)),
                    const SizedBox(width: 5),
                    Text(
                      Localization.keys.dayStreak(streakDays),
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          // ── Row 2 : owl logo + search bar + avatar ───────────────────
          Row(
            children: [
              // Owl logo
              SvgAsset(
                ImagePaths.icLogo,
                iconSize: 36,
                color: AppColors.primary,
              ),
              const SizedBox(width: 12),
              // Search bar
              Expanded(
                child: Container(
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppColors.darkGreyDark,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: AppColors.darkGreyLight,
                      width: 0.5,
                    ),
                  ),
                  child: Row(
                    children: [
                      const SizedBox(width: 14),
                      const Icon(
                        Icons.search_rounded,
                        color: AppColors.mediumGray,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          Localization.keys.searchHint,
                          style: const TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 13,
                            color: AppColors.mediumGray,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              // User avatar
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.darkGreyLight,
                  border: Border.all(
                    color: AppColors.primaryDark.withValues(alpha: 0.5),
                    width: 1.5,
                  ),
                ),
                child: const Icon(
                  Icons.person_rounded,
                  color: AppColors.white,
                  size: 22,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
