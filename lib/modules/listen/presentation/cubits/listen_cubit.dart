import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'dart:convert';
import '../../domain/models/subtitle.dart';
import '../../domain/models/vocabulary.dart';
import '../../data/cache/cache.dart';

part 'listen_cubit.freezed.dart';
part 'listen_state.dart';

class ListenCubit extends Cubit<ListenState> {
  ListenCubit(
      {required String songUrl, required String subtitleFile, String? title})
      : _audioPlayer = AudioPlayer(),
        scrollController = ItemScrollController(),
        super(ListenState(
          songUrl: songUrl,
          subtitleFile: subtitleFile,
          title: title,
          subtitles: const [],
          currentIndex: 0,
          duration: Duration.zero,
          position: Duration.zero,
          isPlaying: false,
          isLoading: true,
          playbackRate: 1.0,
        )) {
    _initialize();
  }

  final AudioPlayer _audioPlayer;
  final ItemScrollController scrollController;

  Future<void> _initialize() async {
    _audioPlayer.onPositionChanged.listen(_onAudioPositionChanged);
    _audioPlayer.onDurationChanged.listen((duration) {
      emit(state.copyWith(duration: duration));
    });
    _audioPlayer.onPlayerStateChanged.listen((playerState) {
      final isPlaying = playerState == PlayerState.playing;
      emit(state.copyWith(isPlaying: isPlaying));
    });

    await _loadSubtitles();
  }

  Future<void> setPlaybackRate(double rate) async {
    await _audioPlayer.setPlaybackRate(rate);
    emit(state.copyWith(playbackRate: rate));
  }

  void increaseFontSize() {
    final newSize = state.fontSize + 1.0;
    emit(state.copyWith(fontSize: newSize));
  }

  void decreaseFontSize() {
    final newSize = (state.fontSize - 1.0).clamp(10.0, 30.0);
    emit(state.copyWith(fontSize: newSize));
  }

  void resetFontSize() {
    emit(state.copyWith(fontSize: 14.0));
  }

  Future<void> _loadSubtitles() async {
    try {
      emit(state.copyWith(isLoading: true, errorMessage: null));
      // Load from assets path provided in pubspec (e.g., assets/srts/Heartstrings and Goodbyes.json)
      final data = await rootBundle.loadString(state.subtitleFile!);
      final parsed = _parseJson(data);
      emit(state.copyWith(subtitles: parsed, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  List<Subtitle> _parseJson(String jsonData) {
    final List<dynamic> jsonList = json.decode(jsonData);
    final subtitles = <Subtitle>[];

    for (final item in jsonList) {
      final startTime = item['startTime'] as String;
      final endTime = item['endTime'] as String;
      final englishLine = item['englishLine'] as String;
      final arabicTranslation = item['arabicTranslation'] as String?;
      final grammarNote = item['grammarNote'] as String?;

      // Parse vocabulary if it exists
      List<Vocabulary>? vocabulary;
      if (item['vocabulary'] != null) {
        final vocabList = item['vocabulary'] as List<dynamic>;
        vocabulary = vocabList
            .map((v) => Vocabulary.fromJson(v as Map<String, dynamic>))
            .toList();
      }

      final start = _parseDurationFromJson(startTime);
      final end = _parseDurationFromJson(endTime);

      subtitles.add(Subtitle(
        start: start,
        end: end,
        text: englishLine,
        arabicTranslation: arabicTranslation,
        grammarNote: grammarNote,
        vocabulary: vocabulary,
      ));
    }

    return subtitles;
  }

  Duration _parseDurationFromJson(String time) {
    // Format: "00:00:10,200"
    final parts = time.split(':');
    final secondsParts = parts[2].split(',');
    return Duration(
      hours: int.parse(parts[0]),
      minutes: int.parse(parts[1]),
      seconds: int.parse(secondsParts[0]),
      milliseconds: int.parse(secondsParts[1]),
    );
  }

  void _onAudioPositionChanged(Duration position) {
    emit(state.copyWith(position: position));
    for (var i = 0; i < state.subtitles.length; i++) {
      final item = state.subtitles[i];
      if (position >= item.start && position <= item.end) {
        if (state.currentIndex != i) {
          emit(state.copyWith(currentIndex: i));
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

  Future<void> togglePlayPause() async {
    if (state.isPlaying) {
      await _audioPlayer.pause();
      emit(state.copyWith(isPlaying: false));
    } else {
      final urlOrAsset = state.songUrl!;
      if (urlOrAsset.startsWith('http')) {
        final cache = Cache();
        final cachedFile = await cache.load(urlOrAsset);
        if (cachedFile != null) {
          await _audioPlayer.play(DeviceFileSource(cachedFile.path));
        } else {
          await _audioPlayer.play(UrlSource(urlOrAsset));
          cache.load(urlOrAsset);
        }
      } else {
        await _audioPlayer.play(AssetSource(urlOrAsset));
      }
      emit(state.copyWith(isPlaying: true));
    }
  }

  Future<void> seekTo(Duration position) async {
    await _audioPlayer.seek(position);
    emit(state.copyWith(position: position));
  }

  Future<void> jumpToSubtitle(int index) async {
    if (index < 0 || index >= state.subtitles.length) return;
    await seekTo(state.subtitles[index].start);
    scrollController.scrollTo(
      index: index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  Future<void> nextLine() async {
    final next = state.currentIndex + 1;
    if (next < state.subtitles.length) {
      await jumpToSubtitle(next);
    }
  }

  Future<void> previousLine() async {
    final prev = state.currentIndex - 1;
    if (prev >= 0) {
      await jumpToSubtitle(prev);
    }
  }

  Future<void> playLine(int index) async {
    await jumpToSubtitle(index);
    if (!state.isPlaying) {
      await togglePlayPause();
    }
  }

  @override
  Future<void> close() {
    _audioPlayer.dispose();
    return super.close();
  }
}
