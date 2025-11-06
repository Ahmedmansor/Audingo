import 'package:audingo/app/navigation/routes.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/common/widgets/components/screen_app_bar.dart';
import 'package:audingo/localization/localization.dart';
import 'package:audingo/modules/home/domain/entity/education_item_model.dart';
import 'package:audingo/modules/quiz/presentation/cubits/quiz_cubit.dart';
import 'package:audingo/modules/words_translation/presentation/screens/words_translation_screen.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';

class SeeAllSongsArgs {
  final List<dynamic> educationItems;

  const SeeAllSongsArgs({required this.educationItems});
}

class SeeAllSongsScreen extends StatefulWidget {
  final List<dynamic> educationItems;

  const SeeAllSongsScreen({
    super.key,
    required this.educationItems,
  });

  @override
  State<SeeAllSongsScreen> createState() => _SeeAllSongsScreenState();
}

class _SeeAllSongsScreenState extends State<SeeAllSongsScreen> {
  bool _isGridView = false;

  // Cast items once for use throughout the widget
  late final List<EducationItemModel> _items =
      widget.educationItems.cast<EducationItemModel>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ScreenAppBar(
        Localization.keys.allSongs,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 8),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: Icon(
                _isGridView ? Icons.view_list : Icons.grid_view,
                color: AppColors.primary,
              ),
              onPressed: () {
                setState(() {
                  _isGridView = !_isGridView;
                });
              },
              tooltip: _isGridView ? 'List View' : 'Grid View',
            ),
          ),
        ],
      ),
      body: _items.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.music_off,
                    size: 64,
                    color: Colors.grey.shade400,
                  ),
                  Gaps.dp16,
                  Text(
                   Localization.keys.noSongsAvailable,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ],
              ),
            )
          : _isGridView
              ? _buildGridView()
              : _buildListView(),
    );
  }

  Widget _buildListView() {
    final quizCubit = QuizCubit.get(context);

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemCount: _items.length,
      itemBuilder: (context, index) {
        final item = _items[index];
        return _buildListItem(item, quizCubit);
      },
    );
  }

  Widget _buildGridView() {
    final quizCubit = QuizCubit.get(context);

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.68, // Adjusted for better content fit
      ),
      itemCount: _items.length,
      itemBuilder: (context, index) {
        final item = _items[index];
        return _buildGridItem(item, quizCubit);
      },
    );
  }

  Widget _buildListItem(EducationItemModel item, QuizCubit quizCubit) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Material(
        color: AppColors.offWhiteLightGrey,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: () => _navigateToSong(item, quizCubit),
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              // Main content
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    // Enhanced thumbnail with shadow
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.15),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                      child: _buildThumbnailImage(item.image, size: 72),
                    ),
                    Gaps.dp16,
                    // Content
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            item.title,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16,
                                  color: AppColors.textPrimary,
                                ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    Gaps.dp12,
                    // Chevron icon with background
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.chevron_right,
                        color: AppColors.primary,
                        size: 20,
                      ),
                    ),
                  ],
                ),
              ),
              // Level badges positioned at center bottom of the entire item
              if (item.level != null && item.level!.isNotEmpty)
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(16),
                        bottomRight: Radius.circular(16),
                      ),
                    ),
                    child: Wrap(
                      spacing: 3,
                      runSpacing: 2,
                      alignment: WrapAlignment.center,
                      children: item.level!.entries.map((entry) {
                        return _buildLevelBadge(
                          entry.key,
                          entry.value,
                          isCompact: true,
                        );
                      }).toList(),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGridItem(EducationItemModel item, QuizCubit quizCubit) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 16,
            offset: const Offset(0, 6),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Material(
        color: AppColors.offWhiteLightGrey,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: () => _navigateToSong(item, quizCubit),
          borderRadius: BorderRadius.circular(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Enhanced poster image with gradient overlay and level badges positioned at left
              Expanded(
                flex: 4,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    _buildPosterImage(item.image),
                    // Gradient overlay for better text readability
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(20),
                          ),
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withOpacity(0.4),
                            ],
                            stops: const [0.6, 1.0],
                          ),
                        ),
                      ),
                    ),
                    // Level badges positioned at left
                    if (item.level != null && item.level!.isNotEmpty)
                      Positioned(
                        left: 0,
                        bottom: 0,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.6),
                            borderRadius: const BorderRadius.only(
                              bottomLeft: Radius.circular(20),
                              topRight: Radius.circular(8),
                            ),
                          ),
                          child: Wrap(
                            spacing: 3,
                            runSpacing: 2,
                            direction: Axis.vertical,
                            children: item.level!.entries.map((entry) {
                              return _buildLevelBadge(
                                entry.key,
                                entry.value,
                                isCompact: true,
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              // Title with enhanced styling
              Flexible(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  child: Text(
                    item.title,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                          height: 1.3,
                          color: AppColors.textPrimary,
                        ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper methods for building UI components

  /// Build thumbnail image for list view
  Widget _buildThumbnailImage(String imageUrl, {required double size}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: imageUrl.isNotEmpty
          ? Image.network(
              imageUrl,
              width: size,
              height: size,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return _buildPlaceholderIcon(size: size);
              },
            )
          : _buildPlaceholderIcon(size: size),
    );
  }

  /// Build poster image for grid view
  Widget _buildPosterImage(String imageUrl) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(
        top: Radius.circular(20),
      ),
      child: imageUrl.isNotEmpty
          ? Image.network(
              imageUrl,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return _buildPlaceholderContainer();
              },
            )
          : _buildPlaceholderContainer(),
    );
  }

  /// Build placeholder icon container
  Widget _buildPlaceholderIcon({required double size}) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(
        Icons.music_note,
        color: Colors.grey[400],
        size: size * 0.4,
      ),
    );
  }

  /// Build placeholder container for grid view
  Widget _buildPlaceholderContainer() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      child: Center(
        child: Icon(
          Icons.music_note,
          size: 48,
          color: Colors.grey[400],
        ),
      ),
    );
  }

  /// Get color for each level
  Color _getLevelColor(String level) {
    switch (level.toUpperCase()) {
      case 'A1':
        return const Color(0xFF4CAF50); // Green
      case 'A2':
        return const Color(0xFF2196F3); // Blue
      case 'B1':
        return const Color(0xFFFF9800); // Orange
      case 'B2':
        return const Color(0xFF9C27B0); // Purple
      case 'C1':
        return const Color(0xFFF44336); // Red
      case 'C2':
        return const Color(0xFFE91E63); // Pink
      default:
        return AppColors.primary;
    }
  }

  /// Build individual level badge
  Widget _buildLevelBadge(String level, String percentage,
      {bool isCompact = false}) {
    final color = _getLevelColor(level);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isCompact ? 4 : 5,
        vertical: isCompact ? 2 : 2.5,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(isCompact ? 4 : 5),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.25),
            blurRadius: 2,
            offset: const Offset(0, 1),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Text(
        '$level: $percentage',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
          fontSize: isCompact ? 8 : 10,
          height: 1.0,
        ),
      ),
    );
  }

  void _navigateToSong(EducationItemModel item, QuizCubit quizCubit) {
    final args = WordsTranslationArgs(
      title: item.title,
      words: item.words,
      allQuestionsList: item.questions,
      allAnswersList: item.answers,
      videoId: item.videoId,
      subtitleFile: item.subtitleFile,
      songUrl: item.songUrl,
    );

    WordsTranslationRoute($extra: args).push(context);
    quizCubit.clearSelectedQuestions();
  }
}
