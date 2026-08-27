import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:fimber/fimber.dart';
import 'package:injectable/injectable.dart';
import 'package:audingo/core/constants/app_constants.dart';
import 'package:audingo/core/error_handler/failure.dart';
import '../../domain/usecases/get_subtitles_usecase.dart';
import '../../domain/models/subtitle.dart';
import '../../data/cache/cache.dart';
import '../../data/failure/listen_failure.dart';

part 'listen_cubit.freezed.dart';
part 'listen_state.dart';

@injectable
class ListenCubit extends Cubit<ListenState> {
  ListenCubit(this._getSubtitlesUsecase)
      : _audioPlayer = AudioPlayer(
          playerId:
              'listen_player_${DateTime.now().millisecondsSinceEpoch}_${_instanceCounter++}',
        ),
        scrollController = ItemScrollController(),
        _instanceId = _instanceCounter - 1,
        super(const ListenState()) {
    Fimber.d(
        'ListenCubit instance created with ID: $_instanceId, playerId: ${_audioPlayer.playerId}');
  }

  static int _instanceCounter = 0;
  final int _instanceId;
  final AudioPlayer _audioPlayer;
  final GetSubtitlesUsecase _getSubtitlesUsecase;
  final ItemScrollController scrollController;
  final ItemPositionsListener itemPositionsListener =
      ItemPositionsListener.create();
  bool _isInitialized = false;
  String? _currentSourceUrl; // Track the currently loaded source URL
  int _visibleItemsCount = 5; // Default estimate, will be updated dynamically

  // Store stream subscriptions to properly dispose them
  StreamSubscription<Duration>? _positionSubscription;
  StreamSubscription<Duration>? _durationSubscription;
  StreamSubscription<PlayerState>? _playerStateSubscription;

  /// Initialize the cubit with song and subtitle data
  Future<void> initializeWithArgs({
    required String songUrl,
    required String educationItemId,
    String? title,
  }) async {
    final resolvedSongUrl = AppConstants.resolveAudioUrl(songUrl) ?? songUrl;

    Fimber.d(
        'ListenCubit[$_instanceId].initializeWithArgs called with songUrl: $resolvedSongUrl, educationItemId: $educationItemId, playerId: ${_audioPlayer.playerId}');

    // Reset initialization state if already initialized with different data
    if (_isInitialized && state.songUrl != resolvedSongUrl) {
      Fimber.d(
          'ListenCubit already initialized with different songUrl (${state.songUrl} -> $resolvedSongUrl), resetting...');
      // Stop and reset current audio
      try {
        await _audioPlayer.stop();
      } catch (e) {
        Fimber.w('Error stopping audio during reset: $e');
      }
      _isInitialized = false;
      _currentSourceUrl = null; // Reset source URL tracking
    }

    // Prevent multiple initializations with the same data
    if (_isInitialized && state.songUrl == resolvedSongUrl) {
      Fimber.d(
          'ListenCubit already initialized with same songUrl ($resolvedSongUrl), skipping...');
      return;
    }

    _isInitialized = true;

    // Stop any currently playing audio before initializing
    try {
      await _audioPlayer.stop();
      Fimber.d('Stopped audio player before initialization');
    } catch (e) {
      Fimber.w('Error stopping audio during initialization: $e');
    }

    emit(state.copyWith(isLoading: true, hasError: false, failure: null));

    // Cancel existing subscriptions if any
    _positionSubscription?.cancel();
    _durationSubscription?.cancel();
    _playerStateSubscription?.cancel();
    try {
      itemPositionsListener.itemPositions
          .removeListener(_updateVisibleItemsCount);
    } catch (e) {
      // Listener might not be added yet, ignore
    }

    // Set up audio player listeners only once and store subscriptions
    _positionSubscription =
        _audioPlayer.onPositionChanged.listen(_onAudioPositionChanged);
    _durationSubscription = _audioPlayer.onDurationChanged.listen((duration) {
      emit(state.copyWith(duration: duration));
    });
    _playerStateSubscription =
        _audioPlayer.onPlayerStateChanged.listen((playerState) {
      final isPlaying = playerState == PlayerState.playing;
      emit(state.copyWith(isPlaying: isPlaying));
    });

    // Track visible items to calculate scroll threshold dynamically
    // Use a small delay to ensure the listener is set up after the widget is built
    Future.delayed(const Duration(milliseconds: 100), () {
      itemPositionsListener.itemPositions.addListener(_updateVisibleItemsCount);
      // Initial calculation
      _updateVisibleItemsCount();
    });

    await loadSubtitles(
        songUrl: resolvedSongUrl, educationItemId: educationItemId, title: title);
  }

  /// Load subtitles from Supabase
  Future<void> loadSubtitles({
    required String songUrl,
    required String educationItemId,
    String? title,
  }) async {
    final resolvedSongUrl = AppConstants.resolveAudioUrl(songUrl) ?? songUrl;
    try {
      emit(state.copyWith(isLoading: true, hasError: false, failure: null));

      final result = await _getSubtitlesUsecase.call(educationItemId);

      result.fold(
        (failure) {
          Fimber.e('Error loading subtitles: ${failure.message}');

          // Convert generic Failure to ListenFailure
          final listenFailure = failure is ListenFailure
              ? failure
              : (failure == Failure.noInternetConnection
                  ? const ListenFailure.noInternetConnection()
                  : const ListenFailure.failedToLoadSubtitles());

          emit(state.copyWith(
            isLoading: false,
            hasError: true,
            failure: listenFailure,
          ));
        },
        (subtitles) {
          Fimber.d('Loaded ${subtitles.length} subtitle entries');
          emit(state.copyWith(
            songUrl: resolvedSongUrl,
            subtitles: subtitles,
            title: title,
            isLoading: false,
            hasError: false,
            failure: null,
          ));

          // Preload audio to get duration before playback starts
          _preloadAudio(resolvedSongUrl, emitDownloading: true);
        },
      );
    } catch (e, stackTrace) {
      Fimber.e('Unexpected error loading subtitles: $e',
          ex: e, stacktrace: stackTrace);
      emit(state.copyWith(
        isLoading: false,
        hasError: true,
        failure: const ListenFailure.unknown(),
      ));
    }
  }

  /// Update visible items count based on ItemPositionsListener
  void _updateVisibleItemsCount() {
    final positions = itemPositionsListener.itemPositions.value;
    if (positions.isEmpty) return;

    // Calculate the range of visible items
    int minIndex = positions.first.index;
    int maxIndex = positions.first.index;

    for (final position in positions) {
      if (position.index < minIndex) minIndex = position.index;
      if (position.index > maxIndex) maxIndex = position.index;
    }

    // Update visible items count (add 1 to include both ends)
    // Use 0.8 of the visible items count to account for app bar and seek bar
    final rawVisibleCount = maxIndex - minIndex + 1;
    _visibleItemsCount = (rawVisibleCount * 0.8).ceil();
    Fimber.d(
        'Visible items count updated: $_visibleItemsCount (raw: $rawVisibleCount, range: $minIndex-$maxIndex)');
  }

  void _onAudioPositionChanged(Duration position) {
    final currentState = state;
    if (currentState.subtitles == null) return;

    // Only emit position updates if duration is known (to prevent slider errors)
    if (currentState.duration == Duration.zero) return;

    emit(currentState.copyWith(position: position));

    // Find current subtitle index
    final subtitles = currentState.subtitles!;
    final totalSubtitles = subtitles.length;

    // Use dynamically calculated visible items count as threshold
    // This ensures we stop scrolling when the last screen's worth of content is visible
    final scrollThreshold = _visibleItemsCount > 0
        ? _visibleItemsCount
        : 5; // Fallback to 5 if not calculated yet

    for (var i = 0; i < totalSubtitles; i++) {
      final item = subtitles[i];
      if (position >= item.start && position <= item.end) {
        if (currentState.currentIndex != i) {
          emit(currentState.copyWith(currentIndex: i));

          // Only scroll if we're not near the end of the list
          // Stop scrolling when the last screen's worth of content is reached
          // This prevents jittering when the last visible items are reached
          if (i < totalSubtitles - scrollThreshold) {
            scrollController.scrollTo(
              index: i,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
          }
        }
        break;
      }
    }
  }

  Future<void> setPlaybackRate(double rate) async {
    await _audioPlayer.setPlaybackRate(rate);
    emit(state.copyWith(playbackRate: rate));
  }

  void increaseFontSize() {
    emit(state.copyWith(fontSize: state.fontSize + 1.0));
  }

  void decreaseFontSize() {
    emit(state.copyWith(fontSize: (state.fontSize - 1.0).clamp(10.0, 30.0)));
  }

  void resetFontSize() {
    emit(state.copyWith(fontSize: 14.0));
  }

  /// Preload audio source to get duration before playback
  Future<void> _preloadAudio(String songUrl,
      {bool emitDownloading = false}) async {
    try {
      // Stop any currently playing audio first to ensure clean state
      try {
        await _audioPlayer.stop();
      } catch (e) {
        Fimber.w('Error stopping audio before preload: $e');
      }

      final resolvedUrl = AppConstants.resolveAudioUrl(songUrl) ?? songUrl;

      Source source;
      if (resolvedUrl.startsWith('http')) {
        final cache = Cache();
        final isCached = await cache.isCached(resolvedUrl);

        if (!isCached && emitDownloading) {
          emit(state.copyWith(isDownloading: true));
        }

        try {
          final cachedFile = await cache.load(resolvedUrl);
          source = cachedFile != null
              ? DeviceFileSource(cachedFile.path)
              : UrlSource(resolvedUrl);

          if (emitDownloading) {
            emit(state.copyWith(isDownloading: false));
          }
        } on ListenFailure catch (failure) {
          // Handle listen failure (internet connection, download errors, etc.)
          Fimber.e('Listen failure while loading audio: ${failure.message}');
          if (emitDownloading) {
            emit(state.copyWith(
              isDownloading: false,
              hasError: true,
              failure: failure,
            ));
          }
          return; // Exit early, don't try to set source
        }
      } else {
        source = AssetSource(resolvedUrl);
      }

      // Set source without playing to get duration
      await _audioPlayer.setSource(source);
      _currentSourceUrl = resolvedUrl; // Track the loaded source

      // Wait a bit for duration to be available (onDurationChanged will fire)
      await Future.delayed(const Duration(milliseconds: 100));

      // Get duration directly if available
      final duration = await _audioPlayer.getDuration();
      if (duration != null) {
        emit(state.copyWith(duration: duration));
      }
    } catch (e) {
      Fimber.e('Error preloading audio: $e');
      if (emitDownloading) {
        emit(state.copyWith(isDownloading: false));
      }
      // Duration will be set when playback starts via onDurationChanged
    }
  }

  Future<void> togglePlayPause() async {
    final currentState = state;
    if (currentState.songUrl == null) return;

    if (currentState.isPlaying) {
      await _audioPlayer.pause();
      emit(currentState.copyWith(isPlaying: false));
    } else {
      final songUrl = currentState.songUrl!;
      final resolvedUrl = AppConstants.resolveAudioUrl(songUrl) ?? songUrl;

      // Check if the source is already loaded and matches the current songUrl
      // If so, we can safely resume from the current position
      if (_currentSourceUrl == resolvedUrl && _isInitialized) {
        // Source is already loaded, just resume to preserve position
        Fimber.d(
            'ListenCubit[$_instanceId] Resuming audio from current position: $resolvedUrl');
        await _audioPlayer.resume();
        emit(currentState.copyWith(isPlaying: true));
      } else {
        // Source is not loaded or different, need to load and play
        Source source;
        if (resolvedUrl.startsWith('http')) {
          final cache = Cache();
          final isCached = await cache.isCached(resolvedUrl);
          if (!isCached) {
            emit(state.copyWith(isDownloading: true));
          }
          try {
            final cachedFile = await cache.load(resolvedUrl);
            source = cachedFile != null
                ? DeviceFileSource(cachedFile.path)
                : UrlSource(resolvedUrl);
            if (!isCached) {
              emit(state.copyWith(isDownloading: false));
            }
          } on ListenFailure catch (failure) {
            // Handle listen failure (internet connection, download errors, etc.)
            Fimber.e('Listen failure while loading audio: ${failure.message}');
            emit(state.copyWith(
              isDownloading: false,
              hasError: true,
              failure: failure,
              isPlaying: false,
            ));
            return; // Exit early, don't try to play
          }
        } else {
          source = AssetSource(resolvedUrl);
        }

        // Stop any currently playing audio first
        try {
          await _audioPlayer.stop();
          Fimber.d('Stopped audio player before playing new source: $resolvedUrl');
        } catch (e) {
          Fimber.w('Error stopping audio before play: $e');
        }

        // Set the source and play
        Fimber.d(
            'ListenCubit[$_instanceId] Playing audio source: $resolvedUrl, playerId: ${_audioPlayer.playerId}');
        await _audioPlayer.play(source);
        _currentSourceUrl = resolvedUrl; // Track the loaded source
        emit(currentState.copyWith(isPlaying: true));
      }
    }
  }

  /// Pause audio playback
  Future<void> pause() async {
    try {
      if (state.isPlaying) {
        await _audioPlayer.pause();
        emit(state.copyWith(isPlaying: false));
      } else {
        // Even if not playing, ensure player is paused
        await _audioPlayer.pause();
      }
    } catch (e) {
      Fimber.w('Error pausing audio: $e');
      // Still emit state change even if pause fails
      emit(state.copyWith(isPlaying: false));
    }
  }

  /// Stop audio playback and reset position
  Future<void> stop() async {
    await _audioPlayer.stop();
    _currentSourceUrl = null; // Reset source URL tracking when stopped
    emit(state.copyWith(isPlaying: false, position: Duration.zero));
  }

  Future<void> seekTo(Duration position) async {
    await _audioPlayer.seek(position);
    emit(state.copyWith(position: position));
  }

  Future<void> jumpToSubtitle(int index) async {
    final currentState = state;
    if (currentState.subtitles == null ||
        index < 0 ||
        index >= currentState.subtitles!.length) {
      return;
    }
    await seekTo(currentState.subtitles![index].start);
    scrollController.scrollTo(
      index: index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  Future<void> nextLine() async {
    final currentState = state;
    if (currentState.subtitles == null) return;

    final next = currentState.currentIndex + 1;
    if (next < currentState.subtitles!.length) {
      await jumpToSubtitle(next);
    }
  }

  Future<void> previousLine() async {
    final currentState = state;
    if (currentState.subtitles == null) return;

    final prev = currentState.currentIndex - 1;
    if (prev >= 0) {
      await jumpToSubtitle(prev);
    }
  }

  Future<void> playLine(int index) async {
    await jumpToSubtitle(index);
    final currentState = state;
    if (currentState.subtitles != null && !currentState.isPlaying) {
      await togglePlayPause();
    }
  }

  @override
  Future<void> close() {
    _isInitialized = false;

    // Cancel all stream subscriptions
    _positionSubscription?.cancel();
    _durationSubscription?.cancel();
    _playerStateSubscription?.cancel();
    itemPositionsListener.itemPositions
        .removeListener(_updateVisibleItemsCount);
    _positionSubscription = null;
    _durationSubscription = null;
    _playerStateSubscription = null;

    // Dispose audio player
    _audioPlayer.dispose();

    // ItemScrollController doesn't need explicit disposal, but we can clear it
    // Note: ScrollablePositionedList handles controller disposal

    return super.close();
  }
}
