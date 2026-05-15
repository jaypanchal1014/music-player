import 'package:flutter_music_player/src/music_item.dart';
import 'package:just_audio/just_audio.dart';

class MusicManager {
  final AudioPlayer player = AudioPlayer();

  final List<MusicItem> songs;

  int currentIndex = 0;

  MusicManager({required this.songs});

  MusicItem get currentSong => songs[currentIndex];

  Future<void> init() async {
    await player.setUrl(currentSong.url);
  }

  Future<void> play() async {
    await player.play();
  }

  Future<void> pause() async {
    await player.pause();
  }

  Future<void> next() async {
    if (currentIndex < songs.length - 1) {
      currentIndex++;
         
      await player.setUrl(currentSong.url);

      play();
    }
  }

  Future<void> previous() async {
    if (currentIndex > 0) {
      currentIndex--;

      await player.setUrl(currentSong.url);

      play();
    }
  }

  Future<void> seek(Duration position) async {
    await player.seek(position);
  }

  void dispose() {
    player.dispose();
  }
}
