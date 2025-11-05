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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Stack(
              children: [
                Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[700],
                      borderRadius: BorderRadius.circular(16),
                      image: image.isNotEmpty
                          ? DecorationImage(
                              image: NetworkImage(image), fit: BoxFit.cover)
                          : null,
                    ),
                    height: 250,
                    width: 500),
                Positioned(
                  child: Container(
                    padding: const EdgeInsets.only(left: 6),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(colors: [
                        Color.fromARGB(255, 126, 98, 40),
                        Colors.black54,
                        Colors.black45,
                        Colors.black38,
                        Colors.black26,
                        Colors.black12,
                      ]),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(16),
                        bottomLeft: Radius.circular(16),
                      ),
                    ),
                    height: 250,
                    width: 200,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        LevelsOfTheAudio(alphabet: 'A1', level: level),
                        LevelsOfTheAudio(alphabet: 'A2', level: level),
                        LevelsOfTheAudio(alphabet: 'B1', level: level),
                        LevelsOfTheAudio(alphabet: 'B2', level: level),
                        LevelsOfTheAudio(alphabet: 'C1', level: level),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Gaps.dp8,
          Text(
            ' $title',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ],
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
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: '$alphabet= ',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: AppColors.primary, // Color for 'A1'
            ),
          ),
          TextSpan(
            text: '${level?[alphabet] ?? ''}',
            style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                backgroundColor: Colors.black26 // Color for level?['A1']
                ),
          ),
        ],
      ),
    );
  }
}
