import 'package:flutter/material.dart';
import 'package:flutter_music_player/flutter_music_player.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: const DemoPage(),
    );
  }
}

class DemoPage extends StatelessWidget {
  const DemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Music Player')),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: MusicPlayer(
            /// SONG LIST
            songs: const [
              MusicItem(
                title: 'SoundHelix Song 1',

                artist: 'Artist 1',

                url:
                    'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3',
              ),

              MusicItem(
                title: 'SoundHelix Song 2',

                artist: 'Artist 2',

                url:
                    'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3',
              ),

              MusicItem(
                title: 'SoundHelix Song 3',

                artist: 'Artist 3',

                url:
                    'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-3.mp3',
              ),
            ],

            /// OPTIONS
            showNextButton: true,

            showPreviousButton: true,

            showProgressBar: true,

            showDuration: true,
          ),
        ),
      ),
    );
  }
}
