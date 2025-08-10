import 'package:audioplayers/audioplayers.dart';

// class SoundManager {
//   static final AudioPlayer _player = AudioPlayer();

//   static Future<void> playSound() async {
//     await _player.play(AssetSource('cardgame/sound/wheelStart.wav'));
//   }

//   static Future<void> chipSound() async {
//     await _player.play(AssetSource('buttonsound/coin.mp3'));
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
