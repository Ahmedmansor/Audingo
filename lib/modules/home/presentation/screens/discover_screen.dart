import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/common/widgets/svg_asset.dart';
import 'package:audingo/modules/home/domain/entity/education_item_model.dart';
import 'package:audingo/modules/quiz/presentation/cubits/quiz_cubit.dart';
import 'package:audingo/modules/home/presentation/widgets/song_and_lyrics_in_discover_screen_view.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:audingo/resources/image_paths.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var singleEducationNavigateToCubit = QuizCubit.get(context);
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: SvgAsset(ImagePaths.icAudingoLogo, iconSize: 30),
        centerTitle: false,
        backgroundColor: AppColors.white,
        shadowColor: AppColors.paleSlateGray.withAlpha(80),
        surfaceTintColor: Colors.transparent,
        elevation: 1,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        children: [
          Gaps.dp16,
          SongsAndLyricsInDiscoverScreenView(
            singleEducationNavigateToCubit: singleEducationNavigateToCubit,
            text: 'Learn with Music 🎵',
            educationItemsModel: englishSongs,
          ),
        ],
      ).animate().fadeIn(duration: 600.ms, curve: Curves.easeIn),
    );
  }
}
