import 'package:audioplayers/audioplayers.dart';

class SoundManager {
  static final AudioPlayer _player = AudioPlayer();

  static Future<void> playSound() async {
    await _player.play(AssetSource('cardgame/sound/wheelStart.wav'));
  }

  static Future<void> chipSound() async {
    await _player.play(AssetSource('buttonsound/coin.mp3'));
  }
}
