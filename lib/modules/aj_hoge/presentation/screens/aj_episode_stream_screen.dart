import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/common/widgets/components/screen_app_bar.dart';
import 'package:audingo/localization/localization.dart';
import 'package:audingo/modules/aj_hoge/domain/entities/aj_episode_detail.dart';
import 'package:audingo/modules/aj_hoge/domain/entities/aj_section.dart';
import 'package:audingo/modules/listen/presentation/widgets/listen_screen_keep_alive.dart';
import 'package:audingo/modules/listen/presentation/screens/listen_screen.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';

class AjEpisodeStreamArgs {
  final AjEpisodeDetail episodeDetail;

  const AjEpisodeStreamArgs({
    required this.episodeDetail,
  });
}

class AjEpisodeStreamScreen extends StatefulWidget {
  const AjEpisodeStreamScreen({
    super.key,
    required this.args,
  });

  final AjEpisodeStreamArgs args;

  @override
  State<AjEpisodeStreamScreen> createState() => _AjEpisodeStreamScreenState();
}

class _AjEpisodeStreamScreenState extends State<AjEpisodeStreamScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final Map<int, GlobalKey<State<ListenScreenKeepAlive>>> _sectionKeys = {};
  int _previousTabIndex = 0;

  @override
  void initState() {
    super.initState();
    final sections = widget.args.episodeDetail.sections;
    _tabController = TabController(
      length: sections.length,
      vsync: this,
      initialIndex: 0,
    );

    // Create GlobalKeys for each section
    for (int i = 0; i < sections.length; i++) {
      _sectionKeys[i] = GlobalKey<State<ListenScreenKeepAlive>>();
    }

    // Listen to tab changes to pause previous section's audio
    _tabController.addListener(_onTabChanged);
  }

  void _onTabChanged() {
    // Pause previous section's audio immediately when tab starts changing
    if (_tabController.indexIsChanging) {
      final previousIndex = _tabController.previousIndex;
      final previousKey = _sectionKeys[previousIndex];
      if (previousKey?.currentState != null) {
        final state = previousKey!.currentState;
        if (state is ListenScreenKeepAliveState) {
          state.pauseAudio();
        }
      }
    } else {
      // Tab change is complete - ensure previous section is paused
      final currentIndex = _tabController.index;
      if (_previousTabIndex != currentIndex) {
        final previousKey = _sectionKeys[_previousTabIndex];
        if (previousKey?.currentState != null) {
          final state = previousKey!.currentState;
          if (state is ListenScreenKeepAliveState) {
            state.pauseAudio();
          }
        }
        _previousTabIndex = currentIndex;
      }
    }
  }

  @override
  void dispose() {
    _tabController.removeListener(_onTabChanged);
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sections = widget.args.episodeDetail.sections;

    return Scaffold(
      appBar: ScreenAppBar(
        widget.args.episodeDetail.episode.title,
        hideBackButton: false,
      ),
      body: Column(
        children: [
          // Sticky Tab Bar
          _buildStickyTabBar(context, sections),
          // Content based on selected tab
          Expanded(
            child: _buildSelectedSection(context, sections),
          ),
        ],
      ),
    );
  }

  Widget _buildStickyTabBar(BuildContext context, List<AjSection> sections) {
    return Container(
      height: 48, // Fixed height to prevent overflow
      decoration: BoxDecoration(
        color: AppColors.darkGreyLight,
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TabBar(
        controller: _tabController,
        isScrollable: true, // Keep scrollable but with better styling
        dividerColor: Colors.transparent,
        indicator: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: AppColors.primary,
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        indicatorPadding: const EdgeInsets.symmetric(
          horizontal: 4,
          vertical: 8,
        ),
        labelColor: AppColors.white,
        unselectedLabelColor: AppColors.mediumGray,
        labelStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
        unselectedLabelStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w500,
              fontSize: 13,
            ),
        tabs: sections.asMap().entries.map((entry) {
          final index = entry.key;
          final section = entry.value;
          return Tab(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              margin: EdgeInsets.only(
                right: index < sections.length - 1 ? 8 : 0,
              ),
              child: Text(section.title),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSelectedSection(BuildContext context, List<AjSection> sections) {
    if (sections.isEmpty) {
      return _buildEmptyState(context);
    }

    // Use TabBarView to preserve state of each section
    return TabBarView(
      controller: _tabController,
      children: sections.map((section) {
        final audioUrl = section.audioUrl;

        if (audioUrl == null) {
          return _buildNoAudioState(context, section.title);
        }

        // Use ListenScreenKeepAlive to preserve state when switching tabs
        final sectionIndex = sections.indexOf(section);
        return ListenScreenKeepAlive(
          key: _sectionKeys[sectionIndex],
          args: ListenArgs(
            title:
                '${widget.args.episodeDetail.episode.title} - ${section.title}',
            songUrl: audioUrl,
            educationItemId:
                'aj_section:${section.id}', // Special prefix for AJ sections
            hideAppBar:
                true, // Hide app bar since we already have one in AjEpisodeStreamScreen
          ),
        );
      }).toList(),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 64,
            color: AppColors.mediumGray,
          ),
          Gaps.dp16,
          Text(
            Localization.keys.noSectionsAvailable,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.white,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoAudioState(BuildContext context, String sectionTitle) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 64,
            color: AppColors.mediumGray,
          ),
          Gaps.dp16,
          Text(
            Localization.keys.noAudioAvailable(sectionTitle),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.white,
                ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
