import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:fimber/fimber.dart';
import 'package:injectable/injectable.dart';
import '../../domain/usecases/get_subtitles_usecase.dart';
import '../../domain/models/subtitle.dart';
import '../../data/cache/cache.dart';

part 'listen_cubit.freezed.dart';
part 'listen_state.dart';

@injectable
class ListenCubit extends Cubit<ListenState> {
  ListenCubit(this._getSubtitlesUsecase)
      : _audioPlayer = AudioPlayer(),
        scrollController = ItemScrollController(),
        super(const ListenState());

  final AudioPlayer _audioPlayer;
  final GetSubtitlesUsecase _getSubtitlesUsecase;
  final ItemScrollController scrollController;
  bool _isInitialized = false;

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
    // Prevent multiple initializations
    if (_isInitialized) {
      Fimber.d('ListenCubit already initialized, skipping...');
      return;
    }

    _isInitialized = true;

    emit(state.copyWith(isLoading: true, hasError: false, errorMessage: null));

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

    await loadSubtitles(
        songUrl: songUrl, educationItemId: educationItemId, title: title);
  }

  /// Load subtitles from Supabase
  Future<void> loadSubtitles({
    required String songUrl,
    required String educationItemId,
    String? title,
  }) async {
    try {
      emit(
          state.copyWith(isLoading: true, hasError: false, errorMessage: null));

      final result = await _getSubtitlesUsecase.call(educationItemId);

      result.fold(
        (failure) {
          Fimber.e('Error loading subtitles: ${failure.message}');
          emit(state.copyWith(
            isLoading: false,
            hasError: true,
            errorMessage: failure.message,
          ));
        },
        (subtitles) {
          Fimber.d('Loaded ${subtitles.length} subtitle entries');
          emit(state.copyWith(
            songUrl: songUrl,
            subtitles: subtitles,
            title: title,
            isLoading: false,
            hasError: false,
            errorMessage: null,
          ));

          // Preload audio to get duration before playback starts
          _preloadAudio(songUrl);
        },
      );
    } catch (e, stackTrace) {
      Fimber.e('Unexpected error loading subtitles: $e',
          ex: e, stacktrace: stackTrace);
      emit(state.copyWith(
        isLoading: false,
        hasError: true,
        errorMessage: 'An unexpected error occurred',
      ));
    }
  }

  void _onAudioPositionChanged(Duration position) {
    final currentState = state;
    if (currentState.subtitles == null) return;

    // Only emit position updates if duration is known (to prevent slider errors)
    if (currentState.duration == Duration.zero) return;

    emit(currentState.copyWith(position: position));

    // Find current subtitle index
    for (var i = 0; i < currentState.subtitles!.length; i++) {
      final item = currentState.subtitles![i];
      if (position >= item.start && position <= item.end) {
        if (currentState.currentIndex != i) {
          emit(currentState.copyWith(currentIndex: i));
          scrollController.scrollTo(
            index: i,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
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
  Future<void> _preloadAudio(String songUrl) async {
    try {
      Source source;
      if (songUrl.startsWith('http')) {
        final cache = Cache();
        final cachedFile = await cache.load(songUrl);
        source = cachedFile != null
            ? DeviceFileSource(cachedFile.path)
            : UrlSource(songUrl);
      } else {
        source = AssetSource(songUrl);
      }

      // Set source without playing to get duration
      await _audioPlayer.setSource(source);

      // Wait a bit for duration to be available (onDurationChanged will fire)
      await Future.delayed(const Duration(milliseconds: 100));

      // Get duration directly if available
      final duration = await _audioPlayer.getDuration();
      if (duration != null) {
        emit(state.copyWith(duration: duration));
      }
    } catch (e) {
      Fimber.e('Error preloading audio: $e');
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
      // Try to resume if source is already set, otherwise play with source
      try {
        await _audioPlayer.resume();
      } catch (e) {
        // If resume fails, source might not be set yet, set it and play
        final songUrl = currentState.songUrl!;
        Source source;
        if (songUrl.startsWith('http')) {
          final cache = Cache();
          final cachedFile = await cache.load(songUrl);
          source = cachedFile != null
              ? DeviceFileSource(cachedFile.path)
              : UrlSource(songUrl);
        } else {
          source = AssetSource(songUrl);
        }
        await _audioPlayer.play(source);
      }
      emit(currentState.copyWith(isPlaying: true));
    }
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
