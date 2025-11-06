import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';

class EducationListViewItem extends StatelessWidget {
  const EducationListViewItem({
    super.key,
    required this.title,
    required this.image,
    required this.onTap,
    required this.level,
  });

  final String title;
  final String image;
  final Map? level;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 16),
        width: 280,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1:1 Aspect Ratio Container
            AspectRatio(
              aspectRatio: 1.0,
              child: Stack(
                clipBehavior: Clip.hardEdge,
                children: [
                  // Main image container with enhanced shadow
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[700],
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withAlpha(77),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                          spreadRadius: 0,
                        ),
                      ],
                      image: image.isNotEmpty
                          ? DecorationImage(
                              image: NetworkImage(image),
                              fit: BoxFit.cover,
                            )
                          : null,
                    ),
                  ),
                  // Subtle gradient overlay for depth
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withAlpha(77),
                          ],
                          stops: const [0.6, 1.0],
                        ),
                      ),
                    ),
                  ),
                  // Vertical level indicators on the left side
                  Positioned(
                    left: 0,
                    bottom: 0,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 10, bottom: 10),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          LevelsOfTheAudio(
                            alphabet: 'A1',
                            level: level,
                          ),
                          Gaps.dp6,
                          LevelsOfTheAudio(
                            alphabet: 'A2',
                            level: level,
                          ),
                          Gaps.dp6,
                          LevelsOfTheAudio(
                            alphabet: 'B1',
                            level: level,
                          ),
                          Gaps.dp6,
                          LevelsOfTheAudio(
                            alphabet: 'B2',
                            level: level,
                          ),
                          Gaps.dp6,
                          LevelsOfTheAudio(
                            alphabet: 'C1',
                            level: level,
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Enhanced Play button with glow effect
                  Positioned(
                    bottom: 16,
                    right: 16,
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withAlpha(128),
                            blurRadius: 16,
                            spreadRadius: 2,
                            offset: const Offset(0, 4),
                          ),
                          BoxShadow(
                            color: Colors.black.withAlpha(77),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.play_arrow_rounded,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Gaps.dp12,
            // White title with shadow for dark mood
            Text(
              title,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: Colors.white,
                height: 1.3,
                letterSpacing: 0.2,
                shadows: [
                  Shadow(
                    color: Colors.black.withAlpha(128),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class LevelsOfTheAudio extends StatelessWidget {
  const LevelsOfTheAudio({
    super.key,
    required this.level,
    required this.alphabet,
  });

  final Map? level;
  final String alphabet;

  @override
  Widget build(BuildContext context) {
    final levelValue = level?[alphabet] ?? '';
    if (levelValue.toString().isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      width: 55,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primary.withAlpha(230),
            AppColors.primary.withAlpha(179),
          ],
        ),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: Colors.white.withAlpha(77),
          width: 0.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(51),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            alphabet,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 0.3,
            ),
          ),
          Gaps.dp4,
          Container(
            width: 1,
            height: 12,
            decoration: BoxDecoration(
              color: Colors.white.withAlpha(77),
              borderRadius: BorderRadius.circular(0.5),
            ),
          ),
          Gaps.dp4,
          Flexible(
            child: Text(
              levelValue.toString(),
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
