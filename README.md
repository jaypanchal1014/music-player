# Flutter Music Player

A lightweight and customizable Flutter music player package with reusable UI components, playlist support, progress tracking, playback controls, and audio streaming.

# ✨ Features

- ▶️ Play Audio
- ⏸ Pause Audio
- ⏩ Next Song
- ⏪ Previous Song
- 📊 Progress Bar
- ⏱ Duration Tracking
- 🎚 Seek Support
- 🔄 Real-time Stream Updates
- ⚡ Reusable Architecture
- 📱 Responsive Music UI
- 🎧 Network Audio Streaming

---

### demo 


https://github.com/user-attachments/assets/881db4af-8ca7-4d04-aeba-3054ab2f7e3a



# 📦 Installation

Add dependency in your `pubspec.yaml`:

```yaml
dependencies:
  flutter_music_player: 
  path: ../
```

Required dependency:

```yaml
dependencies:
  just_audio: ^0.9.39
```

Then run:

```bash
flutter pub get
```

---

# 🚀 Import

```dart
import 'package:flutter_music_player/flutter_music_player.dart';
```

---

# 🛠 Basic Usage

```dart
MusicPlayer(

  songs: const [

    MusicItem(
      title: 'Song 1',

      artist: 'Artist 1',

      url:
'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3',
    ),

    MusicItem(
      title: 'Song 2',

      artist: 'Artist 2',

      url:
'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3',
    ),
  ],
)
```

---

# 📱 Full Example

```dart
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

      appBar: AppBar(
        title: const Text(
          'Flutter Music Player',
        ),
      ),

      body: Center(

        child: Padding(
          padding:
              const EdgeInsets.all(20),

          child: MusicPlayer(

            songs: const [

              MusicItem(
                title:
                    'SoundHelix Song 1',

                artist: 'Artist 1',

                url:
'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3',
              ),

              MusicItem(
                title:
                    'SoundHelix Song 2',

                artist: 'Artist 2',

                url:
'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3',
              ),

              MusicItem(
                title:
                    'SoundHelix Song 3',

                artist: 'Artist 3',

                url:
'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-3.mp3',
              ),
            ],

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
```

---

# ⚙️ Available Parameters

| Parameter | Type | Description |
|---|---|---|
| `songs` | `List<MusicItem>` | Playlist songs |
| `showNextButton` | `bool` | Show next button |
| `showPreviousButton` | `bool` | Show previous button |
| `showProgressBar` | `bool` | Show progress slider |
| `showDuration` | `bool` | Show current & total duration |

---

# 🎧 Features Included

| Feature | Supported |
|---|---|
| Play / Pause | ✅ |
| Next / Previous | ✅ |
| Progress Seek | ✅ |
| Duration Display | ✅ |
| Streaming Audio | ✅ |
| Real-time Updates | ✅ |

---

# ⏱ Duration Display

The player automatically shows:

```text
1:24        5:30
```

- Current playback position
- Total song duration

---

# 📊 Progress Bar

The built-in progress slider supports:
- realtime updates
- seeking
- duration tracking

---


# 📄 License

MIT License

Copyright (c) 2026 Excelsior Technologies

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
