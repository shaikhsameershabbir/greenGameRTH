// import 'package:audioplayers/audioplayers.dart';

// class SoundManager {
//   static final AudioPlayer _player =
//       AudioPlayer()..setReleaseMode(ReleaseMode.stop);
//   static final AudioPlayer _coinPlayer =
//       AudioPlayer()..setReleaseMode(ReleaseMode.stop);
//   static final AudioPlayer _timerPlayer =
//       AudioPlayer()..setReleaseMode(ReleaseMode.loop);
//   static final AudioPlayer _clearPlayer =
//       AudioPlayer()..setReleaseMode(ReleaseMode.stop);
//   static final AudioPlayer _winPlayer =
//       AudioPlayer()..setReleaseMode(ReleaseMode.stop);

//   static final AudioPlayer _onScreenStartPlayer =
//       AudioPlayer()..setReleaseMode(ReleaseMode.stop);

//   static bool _isTimerPlaying = false;
//   static bool _areSourcesLoaded = false;

//   static Future<void> preloadSounds() async {
//     if (_areSourcesLoaded) return;

//     try {
//       await Future.wait([
//         _player.setSource(AssetSource('goldenchakri/sound/wheelStart.wav')),
//         _coinPlayer.setSource(AssetSource('goldenchakri/sound/coin.mp3')),
//         _timerPlayer.setSource(AssetSource('goldenchakri/sound/timer2.mp3')),
//         _clearPlayer.setSource(AssetSource('goldenchakri/sound/clear.mp3')),
//         _winPlayer.setSource(AssetSource('goldenchakri/sound/win.wav')),
//         _onScreenStartPlayer.setSource(
//           AssetSource('goldenchakri/sound/onscreenstart.mp3'),
//         ),
//       ]);

//       _areSourcesLoaded = true;
//     } catch (e) {
//       print('Error preloading sounds: $e');
//     }
//   }

//   static Future<void> playSound() async {
//     try {
//       // await _player.stop();
//       await _player.resume();
//     } catch (e) {
//       print('Error playing wheel sound: $e');
//     }
//   }

//   static Future<void> playCoin() async {
//     try {
//       await _coinPlayer.stop();
//       await _coinPlayer.resume();
//     } catch (e) {
//       print('Error playing coin sound: $e');
//     }
//   }

//   static Future<void> playTimer() async {
//     try {
//       _isTimerPlaying = true;
//       await _timerPlayer.stop();
//       await _timerPlayer.resume();
//     } catch (e) {
//       print('Error playing timer sound: $e');
//     }
//   }

//   static Future<void> stopTimer() async {
//     try {
//       _timerPlayer.pause(); // Immediate pause
//       _timerPlayer.stop(); // Complete stop
//       _isTimerPlaying = false;
//     } catch (e) {
//       print('Error stopping timer sound: $e');
//     }
//   }

//   static Future<void> playClear() async {
//     try {
//       await _clearPlayer.stop();
//       await _clearPlayer.resume();
//     } catch (e) {
//       print('Error playing clear sound: $e');
//     }
//   }

//   static Future<void> playWin() async {
//     try {
//       await _winPlayer.stop();
//       await _winPlayer.resume();
//     } catch (e) {
//       print('Error playing win sound: $e');
//     }
//   }

//   static Future<void> playOnScreenStart() async {
//     try {
//       await _onScreenStartPlayer.stop();
//       await _onScreenStartPlayer.resume();
//     } catch (e) {
//       print('Error playing win sound: $e');
//     }
//   }

//   static Future<void> stopAllSounds() async {
//     try {
//       await Future.wait([
//         _player.stop(),
//         _coinPlayer.stop(),
//         _timerPlayer.stop(),
//         _clearPlayer.stop(),
//         _winPlayer.stop(),
//         _onScreenStartPlayer.stop(),
//       ]);
//       _isTimerPlaying = false;
//     } catch (e) {
//       print('Error stopping sounds: $e');
//     }
//   }

//   static void dispose() {
//     _player.dispose();
//     _coinPlayer.dispose();
//     _timerPlayer.dispose();
//     _clearPlayer.dispose();
//     _winPlayer.dispose();
//     _onScreenStartPlayer.dispose();
//     _areSourcesLoaded = false;
//   }
// }
// import 'package:audioplayers/audioplayers.dart';

// class SoundManager {
//   static final AudioPlayer _player = AudioPlayer();
//   static final AudioPlayer _coinPlayer = AudioPlayer();
//   static final AudioPlayer _timerPlayer = AudioPlayer();
//   static final AudioPlayer _clearPlayer = AudioPlayer();

//   // Play methods
//   static Future<void> playSound() async {
//     await _player.play(
//       AssetSource('goldenchakri/sound/wheelStart.mp3'),
//     );
//   }

//   static Future<void> playCoin() async {
//     await _coinPlayer.play(AssetSource('goldenchakri/sound/coin.mp3'));
//   }

//   static Future<void> playTimer() async {
//     // First, ensure the timer is completely stopped and reset
//     await stopTimer();

//     // Then set up and play
//     _timerPlayer.setReleaseMode(ReleaseMode.loop);
//     await _timerPlayer.play(AssetSource('goldenchakri/sound/timer2.mp3'));
//   }

//   static Future<void> playClear() async {
//     await _clearPlayer.play(AssetSource('goldenchakri/sound/clear.mp3'));
//   }

//   // Stop methods
//   static Future<void> stopSound() async {
//     await _player.stop();
//   }

//   static Future<void> stopCoin() async {
//     await _coinPlayer.stop();
//   }

//   static Future<void> stopTimer() async {
//     try {
//       // Stop playback first
//       await _timerPlayer.stop();
//       // Reset release mode after stopping
//       _timerPlayer.setReleaseMode(ReleaseMode.stop);
//       // Release resources
//       await _timerPlayer.release();
//     } catch (e) {
//       print("Error stopping timer: $e");
//     }
//   }

//   static Future<void> stopClear() async {
//     await _clearPlayer.stop();
//   }

//   // Stop all sounds
//   static Future<void> stopAllSounds() async {
//     await _player.stop();
//     await _coinPlayer.stop();
//     await stopTimer(); // Use the dedicated stopTimer method
//     await _clearPlayer.stop();
//   }
// }
import 'package:audioplayers/audioplayers.dart';

// class SoundManager {
//   static final AudioPlayer _player = AudioPlayer();
//   static final AudioPlayer _coinPlayer = AudioPlayer();
//   static final AudioPlayer _timerPlayer = AudioPlayer();
//   static final AudioPlayer _clearPlayer = AudioPlayer();
//   static final AudioPlayer _winPlayer = AudioPlayer();
//   static bool _isTimerPlaying = false;

//   static Future<void> preloadSounds() async {
//     await _player.setSource(AssetSource('goldenchakri/sound/wheelStart.wav'));
//     await _coinPlayer.setSource(AssetSource('goldenchakri/sound/coin.mp3'));
//     await _timerPlayer.setSource(AssetSource('goldenchakri/sound/timer2.mp3'));
//     await _clearPlayer.setSource(AssetSource('goldenchakri/sound/clear.mp3'));
//     await _winPlayer.setSource(AssetSource('goldenchakri/sound/win.wav'));
//   }

//   // Play methods
//   static void playSound() {
//     _player.play(
//       AssetSource('goldenchakri/sound/wheelStart.wav'),
//       mode: PlayerMode.mediaPlayer,
//     );
//   }

//   static void playWin() {
//     _winPlayer.play(
//       AssetSource('goldenchakri/sound/win.wav'),
//       mode: PlayerMode.lowLatency, // Optimized for short sound
//     );

//   }

//   static void playCoin() {
//     _coinPlayer.play(
//       AssetSource('goldenchakri/sound/coin.mp3'),
//       mode: PlayerMode.lowLatency,
//     );
//     resumeTimerIfNeeded();
//   }

//   static void playTimer() {
//     if (_isTimerPlaying) {
//       return; // Don't start if already playing
//     }

//     try {
//       _isTimerPlaying = true;
//       _timerPlayer.setReleaseMode(ReleaseMode.loop);
//       _timerPlayer.setVolume(1.0); // Ensure full volume
//       _timerPlayer.setPlayerMode(
//         PlayerMode.mediaPlayer,
//       ); // Better for long-playing sounds
//       _timerPlayer.play(
//         AssetSource('goldenchakri/sound/timer2.mp3'),
//         volume: 1.0,
//         mode: PlayerMode.mediaPlayer,
//       );

//       // Add listener for completion (shouldn't happen in loop mode, but just in case)
//       _timerPlayer.onPlayerComplete.listen((event) {
//         if (_isTimerPlaying) {
//           _timerPlayer.resume(); // Resume if we're supposed to be playing
//         }
//       });
//     } catch (e) {
//       print("Error playing timer: $e");
//       _isTimerPlaying = false;
//     }
//   }

//   static void playClear() {
//     final clearPlayer = AudioPlayer();
//     clearPlayer.play(
//       AssetSource('goldenchakri/sound/clear.mp3'),
//       volume: 1.0,
//       mode: PlayerMode.lowLatency,
//     );

//     clearPlayer.stop();

//     clearPlayer.onPlayerComplete.listen((event) {
//       clearPlayer.dispose();
//     });
//   }

//   // Stop methods
//   static void stopSound() {
//     _player.stop();
//   }

//   static void stopCoin() {
//     _coinPlayer.stop();
//   }

//   static void stopTimer() {
//     if (!_isTimerPlaying) {
//       return; // Don't stop if not playing
//     }

//     try {
//       _isTimerPlaying = false; // Set flag first
//       _timerPlayer.stop();
//       _timerPlayer.setReleaseMode(ReleaseMode.stop);
//     } catch (e) {
//       // print("Error stopping timer: $e");
//     }
//   }

//   static void stopClear() {
//     _clearPlayer.stop();
//   }

//   // Stop all sounds
//   static void stopAllSounds() {
//     _isTimerPlaying = false; // Set flag first
//     Future.wait([
//       _player.stop(),
//       _coinPlayer.stop(),
//       _timerPlayer.stop(),
//       _clearPlayer.stop(),
//     ]);
//   }

//   // Dispose all players when app closes
//   static void dispose() {
//     _isTimerPlaying = false;
//     Future.wait([
//       _player.dispose(),
//       _coinPlayer.dispose(),
//       _timerPlayer.dispose(),
//       _clearPlayer.dispose(),
//     ]);
//   }

//   // Resume timer if it was playing
//   static void resumeTimerIfNeeded() {
//     if (_isTimerPlaying) {
//       try {
//         _timerPlayer.resume();
//       } catch (e) {
//         // print("Error resuming timer: $e");
//       }
//     }
//   }
// }

class SoundManager {
  static final AudioPlayer _player =
      AudioPlayer()..setReleaseMode(ReleaseMode.stop);
  static final AudioPlayer _coinPlayer =
      AudioPlayer()..setReleaseMode(ReleaseMode.stop);
  static final AudioPlayer _timerPlayer =
      AudioPlayer()..setReleaseMode(ReleaseMode.loop);
  static final AudioPlayer _clearPlayer =
      AudioPlayer()..setReleaseMode(ReleaseMode.stop);
  static final AudioPlayer _winPlayer =
      AudioPlayer()..setReleaseMode(ReleaseMode.stop);

  static final AudioPlayer _onScreenStartPlayer =
      AudioPlayer()..setReleaseMode(ReleaseMode.stop);

  static bool _isTimerPlaying = false;
  static bool _areSourcesLoaded = false;

  static Future<void> preloadSounds() async {
    if (_areSourcesLoaded) return;

    try {
      await Future.wait([
        _player.setSource(AssetSource('goldenchakri/sound/wheelStart.wav')),
        _coinPlayer.setSource(AssetSource('goldenchakri/sound/coin.mp3')),
        _timerPlayer.setSource(AssetSource('goldenchakri/sound/timer2.mp3')),
        _clearPlayer.setSource(AssetSource('goldenchakri/sound/clear.mp3')),
        _winPlayer.setSource(AssetSource('goldenchakri/sound/win.wav')),
        _onScreenStartPlayer.setSource(
          AssetSource('goldenchakri/sound/onscreenstart.mp3'),
        ),
      ]);

      _areSourcesLoaded = true;
    } catch (e) {
      print('Error preloading sounds: $e');
    }
  }

  static Future<void> playSound() async {
    try {
      // await _player.stop();
      await _player.resume();
    } catch (e) {
      print('Error playing wheel sound: $e');
    }
  }

  static Future<void> playCoin() async {
    try {
      await _coinPlayer.stop();
      await _coinPlayer.resume();
    } catch (e) {
      print('Error playing coin sound: $e');
    }
  }

  static Future<void> playTimer() async {
    try {
      _isTimerPlaying = true;
      await _timerPlayer.stop();
      await _timerPlayer.resume();
    } catch (e) {
      print('Error playing timer sound: $e');
    }
  }

  static Future<void> stopTimer() async {
    try {
      _timerPlayer.pause(); // Immediate pause
      _timerPlayer.stop(); // Complete stop
      _isTimerPlaying = false;
    } catch (e) {
      print('Error stopping timer sound: $e');
    }
  }

  static Future<void> playClear() async {
    try {
      await _clearPlayer.stop();
      await _clearPlayer.resume();
    } catch (e) {
      print('Error playing clear sound: $e');
    }
  }

  static Future<void> playWin() async {
    try {
      await _winPlayer.stop();
      await _winPlayer.resume();
    } catch (e) {
      print('Error playing win sound: $e');
    }
  }

  static Future<void> playOnScreenStart() async {
    try {
      await _onScreenStartPlayer.stop();
      await _onScreenStartPlayer.resume();
    } catch (e) {
      print('Error playing win sound: $e');
    }
  }

  static Future<void> stopAllSounds() async {
    try {
      await Future.wait([
        _player.stop(),
        _coinPlayer.stop(),
        _timerPlayer.stop(),
        _clearPlayer.stop(),
        _winPlayer.stop(),
        _onScreenStartPlayer.stop(),
      ]);
      _isTimerPlaying = false;
    } catch (e) {
      print('Error stopping sounds: $e');
    }
  }

  static void dispose() {
    _player.dispose();
    _coinPlayer.dispose();
    _timerPlayer.dispose();
    _clearPlayer.dispose();
    _winPlayer.dispose();
    _onScreenStartPlayer.dispose();
    _areSourcesLoaded = false;
  }
}
