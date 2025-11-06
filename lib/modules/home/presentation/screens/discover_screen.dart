import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/common/widgets/svg_asset.dart';
import 'package:audingo/modules/home/domain/entity/education_item.dart';
import 'package:audingo/modules/home/domain/entity/education_item_model.dart';
import 'package:audingo/modules/home/presentation/cubits/home_cubit.dart';
import 'package:audingo/modules/home/presentation/cubits/home_state.dart';
import 'package:audingo/modules/quiz/presentation/cubits/quiz_cubit.dart';
import 'package:audingo/modules/home/presentation/widgets/song_and_lyrics_in_discover_screen_view.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:audingo/resources/image_paths.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';

class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final homeCubit = context.read<HomeCubit>();
    final singleEducationNavigateToCubit = QuizCubit.get(context);

    // Load education items on first build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      homeCubit.loadEducationItems();
    });

    return Scaffold(
      appBar: AppBar(
        title: SvgAsset(ImagePaths.icAudingoLogo, iconSize: 30),
        centerTitle: false,
        shadowColor: AppColors.paleSlateGray.withAlpha(80),
        surfaceTintColor: Colors.transparent,
        elevation: 2,
        toolbarHeight: 60,
      ),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          return state.when(
            initial: () => const Center(
              child: CircularProgressIndicator(),
            ),
            loading: () => const Center(
              child: CircularProgressIndicator(),
            ),
            loaded: (educationItems) {
              // Convert EducationItem to EducationItemModel for compatibility
              final educationItemsModel = educationItems
                  .map((item) => _convertToEducationItemModel(item))
                  .toList();

              return ListView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                children: [
                  Gaps.dp24,
                  SongsAndLyricsInDiscoverScreenView(
                    singleEducationNavigateToCubit:
                        singleEducationNavigateToCubit,
                    text: 'Learn with Music 🎵',
                    educationItemsModel: educationItemsModel,
                  ),
                  Gaps.dp32,
                ],
              ).animate().fadeIn(duration: 600.ms, curve: Curves.easeIn);
            },
            error: (message) => Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 64,
                    color: Colors.red.shade300,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Error loading education items',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    message,
                    style: Theme.of(context).textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () => homeCubit.refresh(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  /// Convert EducationItem domain entity to EducationItemModel for compatibility
  EducationItemModel _convertToEducationItemModel(EducationItem item) {
    // Convert vocabulary words to the old format
    final words = item.vocabularyWords
        .map((vw) => {
              'Arabic': vw.arabic,
              'english': vw.english,
              if (vw.example != null) 'Example': vw.example,
            })
        .toList();

    return EducationItemModel(
      title: item.title,
      image: item.image ?? '', // Provide default empty string if null
      words: words,
      answers: item.answers,
      questions: item.questions,
      videoId: item.videoId,
      level: item.level,
      // For now, we'll use the education item ID as subtitle identifier
      // The ListenScreen will need to be updated to load from Supabase
      subtitleFile: 'supabase://${item.id}', // Special identifier for Supabase
      songUrl: item.songUrl,
    );
  }
}
