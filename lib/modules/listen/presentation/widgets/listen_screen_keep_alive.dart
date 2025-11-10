import 'package:audingo/modules/listen/presentation/screens/listen_screen.dart';
import 'package:audingo/modules/listen/presentation/cubits/listen_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fimber/fimber.dart';

/// Wrapper widget for ListenScreen that preserves state when switching tabs
class ListenScreenKeepAlive extends StatefulWidget {
  final ListenArgs args;
  final GlobalKey<State<ListenScreenKeepAlive>>? keepAliveKey;

  const ListenScreenKeepAlive({
    super.key,
    required this.args,
    this.keepAliveKey,
  });

  @override
  State<ListenScreenKeepAlive> createState() => ListenScreenKeepAliveState();
}

class ListenScreenKeepAliveState extends State<ListenScreenKeepAlive>
    with AutomaticKeepAliveClientMixin {
  final GlobalKey _blocProviderKey = GlobalKey();
  ListenCubit? _cubit;

  @override
  bool get wantKeepAlive => true;

  /// Pause audio for this section
  void pauseAudio() {
    // Try to get cubit from stored reference first
    if (_cubit != null) {
      Fimber.d('Pausing audio using stored cubit reference');
      _cubit!.pause();
      return;
    }

    // Fallback: try to get from context
    final context = _blocProviderKey.currentContext;
    if (context != null) {
      try {
        final cubit = context.read<ListenCubit>();
        Fimber.d('Pausing audio using context read');
        cubit.pause();
        // Store for next time
        _cubit = cubit;
      } catch (e) {
        Fimber.w('Could not pause audio: $e');
      }
    } else {
      Fimber.w('BlocProvider context not available for pausing audio');
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context); // Required for AutomaticKeepAliveClientMixin
    return ListenScreen(
      args: widget.args,
      blocProviderKey: _blocProviderKey, // Pass key to BlocProvider
      onCubitCreated: (cubit) {
        // Store cubit reference when it's created
        Fimber.d('Cubit created for section: ${widget.args.educationItemId}');
        _cubit = cubit;
      },
    );
  }
}
