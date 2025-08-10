import 'package:audioplayers/audioplayers.dart';

class SoundManager {
  static final AudioPlayer _player = AudioPlayer();
  static final AudioPlayer _coinPlayer = AudioPlayer();
  static final AudioPlayer _timerPlayer = AudioPlayer();
  static final AudioPlayer _clearPlayer = AudioPlayer();
  static final AudioPlayer _winPlayer =
      AudioPlayer()..setReleaseMode(ReleaseMode.stop);

  static final AudioPlayer _onScreenStartPlayer =
      AudioPlayer()..setReleaseMode(ReleaseMode.stop);

  static Future<void> playOnScreenStart() async {
    try {
      Future.wait([
        _onScreenStartPlayer.setSource(
          AssetSource('goldenchakri/sound/onscreenstart.mp3'),
        ),
        _onScreenStartPlayer.stop(),
        _onScreenStartPlayer.resume(),
      ]);
    } catch (e) {
      print('Error playing win sound: $e');
    }
  }

  static Future<void> playWin() async {
    try {
      Future.wait([
        _winPlayer.setSource(AssetSource('goldenchakri/sound/win.wav')),
        _winPlayer.stop(),
        _winPlayer.resume(),
      ]);
    } catch (e) {
      print('Error playing win sound: $e');
    }
  }

  // Play methods
  static Future<void> playSound() async {
    await _player.play(AssetSource('homepage/sound/wheelStart.WAV'));
  }

  static Future<void> playCoin() async {
    await _coinPlayer.play(AssetSource('homepage/sound/coin.mp3'));
  }

  static Future<void> playTimer() async {
    await _timerPlayer.play(AssetSource('homepage/sound/timer2.mp3'));
  }

  static Future<void> playClear() async {
    await _clearPlayer.play(AssetSource('homepage/sound/clear.mp3'));
  }

  // Stop methods
  static Future<void> stopSound() async {
    await _player.stop();
  }

  static Future<void> stopCoin() async {
    await _coinPlayer.stop();
  }

  static Future<void> stopTimer() async {
    await _timerPlayer.stop();
  }

  static Future<void> stopClear() async {
    await _clearPlayer.stop();
  }

  // Stop all sounds
  static Future<void> stopAllSounds() async {
    await _player.stop();
    await _coinPlayer.stop();
    await _timerPlayer.stop();
    await _clearPlayer.stop();
  }
}
