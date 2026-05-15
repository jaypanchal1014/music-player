import 'package:flutter/material.dart';
import 'package:flutter_music_player/flutter_music_player.dart';
import 'package:flutter_music_player/src/music_item.dart';
import 'package:flutter_music_player/src/music_manager.dart';

class MusicPlayer extends StatefulWidget {
  final List<MusicItem> songs;

  final bool showNextButton;

  final bool showPreviousButton;

  final bool showProgressBar;

  final bool showDuration;

  const MusicPlayer({
    super.key,
    required this.songs,

    this.showNextButton = true,
    this.showPreviousButton = true,
    this.showProgressBar = true,
    this.showDuration = true,
  });

  @override
  State<MusicPlayer> createState() => _MusicPlayerState();
}

class _MusicPlayerState extends State<MusicPlayer> {
  String formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60);

    final seconds = duration.inSeconds.remainder(60);

    return '$minutes:'
        '${seconds.toString().padLeft(2, '0')}';
  }

  late MusicManager manager;

  @override
  void initState() {
    super.initState();

    manager = MusicManager(songs: widget.songs);

    manager.init();
  }

  @override
  void dispose() {
    manager.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,

      children: [
        /// SONG TITLE
        Text(
          manager.currentSong.title,

          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),

        Text(manager.currentSong.artist),
                                        
        /// PROGRESS BAR
        if (widget.showProgressBar)
          StreamBuilder<Duration>(
            stream: manager.player.positionStream,

            builder: (_, snapshot) {
              final position = snapshot.data ?? Duration.zero;

              final duration = manager.player.duration ?? Duration.zero;

              return Slider(
                value: position.inSeconds.toDouble(),

                max: duration.inSeconds == 0
                    ? 1
                    : duration.inSeconds.toDouble(),

                onChanged: (value) {
                  manager.seek(Duration(seconds: value.toInt()));
                },
              );
            },
          ),

        /// DURATION
        if (widget.showDuration)
          StreamBuilder<Duration>(
            stream: manager.player.positionStream,

            builder: (_, snapshot) {
              final position = snapshot.data ?? Duration.zero;

              final duration = manager.player.duration ?? Duration.zero;

              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    /// CURRENT POSITION
                    Text(formatDuration(position)),

                    /// TOTAL DURATION
                    Text(formatDuration(duration)),
                  ],
                ),
              );
            },
          ),

        /// CONTROLS
        StreamBuilder<bool>(
          stream: manager.player.playingStream,

          builder: (_, snapshot) {
            final isPlaying = snapshot.data ?? false;

            return Row(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                /// PREVIOUS
                if (widget.showPreviousButton)
                  IconButton(
                    onPressed: () {
                      setState(() {
                        manager.previous();
                      });
                    },

                    icon: const Icon(Icons.skip_previous),
                  ),

                /// PLAY / PAUSE
                IconButton(
                  onPressed: () {
                    if (isPlaying) {
                      manager.pause();
                    } else {
                      manager.play();
                    }
                  },

                  icon: Icon(
                    isPlaying ? Icons.pause : Icons.play_arrow,

                    size: 40,
                  ),
                ),

                /// NEXT
                if (widget.showNextButton)
                  IconButton(
                    onPressed: () {
                      setState(() {
                        manager.next();
                      });
                    },

                    icon: const Icon(Icons.skip_next),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}
