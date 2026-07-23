import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/localization/localization.dart';
import 'package:flutter/material.dart';

class ListeningListViewItem extends StatelessWidget {
  const ListeningListViewItem({
    super.key,
    required this.title,
    required this.image,
    required this.onTap,
    required this.level,
    this.subtitle,
    this.width = double.infinity,
  });

  final String title;
  final String image;
  final Map? level;
  final void Function()? onTap;
  final String? subtitle;
  final double width;

  @override
  Widget build(BuildContext context) {
    // Parse title if it contains " - Subtitle", otherwise default subtitle
    final parts = title.split(' - ');
    final displayTitle = parts[0].trim();
    final displaySubtitle = subtitle ??
        (parts.length > 1 ? parts[1].trim() : Localization.keys.listeningLesson);
    final audioBadgeText = Localization.keys.audioBadge;
    final progressByLevelText = Localization.keys.progressByLevel;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.darkGreyDark,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppColors.primary.withValues(alpha: 0.15),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withValues(alpha: 0.25),
              blurRadius: 12,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // ── Header: Cover / Audio Icon + Title & Subtitle + Audio Tag Badge ──
            Row(
              children: [
                // Audio Cover / Gradient Avatar
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        AppColors.audioByLevelGradientStart,
                        AppColors.audioByLevelGradientEnd,
                      ],
                    ),
                    border: Border.all(
                      color: AppColors.primary.withValues(alpha: 0.3),
                      width: 1,
                    ),
                    image: image.isNotEmpty
                        ? DecorationImage(
                            image: NetworkImage(image),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: AppColors.black.withValues(alpha: 0.4),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.headphones_rounded,
                        color: AppColors.primary,
                        size: 22,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                // Title and Audio Subtitle
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        displayTitle,
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: AppColors.white,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(
                            Icons.graphic_eq_rounded,
                            size: 14,
                            color: AppColors.primaryLight,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              displaySubtitle,
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: AppColors.primaryLighter,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                // Listening Badge
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppColors.primary.withValues(alpha: 0.25),
                      width: 0.8,
                    ),
                  ),
                  child: Text(
                    audioBadgeText,
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // ── Divider ──
            Divider(
              color: AppColors.darkGreyLight.withValues(alpha: 0.4),
              height: 1,
            ),
            const SizedBox(height: 12),

            // ── Progress Header ──
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  progressByLevelText,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.mediumGray,
                  ),
                ),
                const Icon(
                  Icons.bar_chart_rounded,
                  size: 16,
                  color: AppColors.mediumGray,
                ),
              ],
            ),
            const SizedBox(height: 8),

            // ── Levels Progress Grid (A1, A2, B1, B2, C1, C2) ──
            Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: ListeningLevelProgressItem(
                        label: 'A1',
                        percentage: level?['A1'] ?? '0%',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ListeningLevelProgressItem(
                        label: 'A2',
                        percentage: level?['A2'] ?? '0%',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: ListeningLevelProgressItem(
                        label: 'B1',
                        percentage: level?['B1'] ?? '0%',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ListeningLevelProgressItem(
                        label: 'B2',
                        percentage: level?['B2'] ?? '0%',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: ListeningLevelProgressItem(
                        label: 'C1',
                        percentage: level?['C1'] ?? '0%',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ListeningLevelProgressItem(
                        label: 'C2',
                        percentage: level?['C2'] ?? '0%',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ListeningLevelProgressItem extends StatelessWidget {
  final String label;
  final dynamic percentage;

  const ListeningLevelProgressItem({
    super.key,
    required this.label,
    required this.percentage,
  });

  @override
  Widget build(BuildContext context) {
    double progress = 0.0;
    String displayPct = '0%';
    if (percentage != null) {
      final String pctStr = percentage.toString().trim();
      displayPct = pctStr.contains('%') ? pctStr : '$pctStr%';
      final cleanPercentage = pctStr.replaceAll('%', '').trim();
      final parsed = double.tryParse(cleanPercentage);
      if (parsed != null) {
        progress = (parsed / 100.0).clamp(0.0, 1.0);
      }
    }

    final hasProgress = progress > 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: hasProgress
                    ? AppColors.primaryLight
                    : AppColors.greyForText,
              ),
            ),
            Text(
              displayPct,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 10,
                fontWeight: hasProgress ? FontWeight.w600 : FontWeight.normal,
                color: hasProgress ? AppColors.white : AppColors.greyForText,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: SizedBox(
            height: 6,
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: AppColors.primary.withValues(alpha: 0.1),
              valueColor: AlwaysStoppedAnimation<Color>(
                hasProgress
                    ? AppColors.primary
                    : AppColors.primary.withValues(alpha: 0.05),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
