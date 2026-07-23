import 'package:audingo/app/theme/app_colors.dart';
import 'package:flutter/material.dart';

class EducationListViewItem extends StatelessWidget {
  const EducationListViewItem({
    super.key,
    required this.title,
    required this.image,
    required this.onTap,
    required this.level,
    this.width = 210,
  });

  final String title;
  final String image;
  final Map? level;
  final void Function()? onTap;
  final double width;

  @override
  Widget build(BuildContext context) {
    // Parse title and artist from "Title - Artist" format if present
    final parts = title.split(' - ');
    final displayTitle = parts[0].trim();
    final displayArtist = parts.length > 1 ? parts[1].trim() : 'English Song';

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 16),
        width: width,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.darkGreyDark, // Matching dark card background
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withValues(alpha: 0.15),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // ── Top Row: Cover Image + Title & Artist ─────────────────────────
            Row(
              children: [
                // Cover Image
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppColors.darkGreyLight,
                    borderRadius: BorderRadius.circular(12),
                    image: image.isNotEmpty
                        ? DecorationImage(
                            image: NetworkImage(image),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  child: image.isEmpty
                      ? const Icon(
                          Icons.music_note_rounded,
                          color: AppColors.white,
                          size: 24,
                        )
                      : null,
                ),
                const SizedBox(width: 10),
                // Title and Artist Column
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        displayTitle,
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: AppColors.white,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 3),
                      Text(
                        displayArtist,
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 11,
                          color: AppColors.greyForText,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // ── Progress Header Label ─────────────────────────────────────────
            const Text(
              'Progress',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: AppColors.greyForText,
              ),
            ),
            const SizedBox(height: 8),
            // ── Levels Progress Grid/Pairs ────────────────────────────────────
            Column(
              children: [
                // Row 1: A1 & A2
                Row(
                  children: [
                    Expanded(
                      child: LevelProgressItem(
                        label: 'A1',
                        percentage: level?['A1'] ?? '0%',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: LevelProgressItem(
                        label: 'A2',
                        percentage: level?['A2'] ?? '0%',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                // Row 2: B1 & B2
                Row(
                  children: [
                    Expanded(
                      child: LevelProgressItem(
                        label: 'B1',
                        percentage: level?['B1'] ?? '0%',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: LevelProgressItem(
                        label: 'B2',
                        percentage: level?['B2'] ?? '0%',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                // Row 3: C1 & C2
                Row(
                  children: [
                    Expanded(
                      child: LevelProgressItem(
                        label: 'C1',
                        percentage: level?['C1'] ?? '0%',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: LevelProgressItem(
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

class LevelProgressItem extends StatelessWidget {
  final String label;
  final dynamic percentage;

  const LevelProgressItem({
    super.key,
    required this.label,
    required this.percentage,
  });

  @override
  Widget build(BuildContext context) {
    // Parse percentage to double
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
                color: hasProgress ? AppColors.white : AppColors.greyForText,
              ),
            ),
            Text(
              displayPct,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 10,
                color: hasProgress ? AppColors.white.withValues(alpha: 0.8) : AppColors.greyForText,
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
              backgroundColor: AppColors.primary.withValues(alpha: 0.15),
              valueColor: AlwaysStoppedAnimation<Color>(
                hasProgress ? AppColors.primary : AppColors.primary.withValues(alpha: 0.05),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
