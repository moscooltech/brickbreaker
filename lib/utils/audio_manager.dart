import 'package:flame_audio/flame_audio.dart';
import 'package:brick_breaker/models/settings_model.dart';
import 'package:brick_breaker/utils/assets.dart';

class AudioManager {
  static final AudioManager _instance = AudioManager._internal();
  factory AudioManager() => _instance;
  AudioManager._internal();

  SettingsModel? _settings;

  Future<void> init() async {
    _settings = await SettingsModel.load();
    // Preload sounds
    await FlameAudio.audioCache.loadAll([
      Assets.hit,
      Assets.breakBrick,
      Assets.powerUp,
      Assets.gameOver,
      Assets.victory,
    ]);
  }

  void playSound(String file) {
    if (_settings?.soundEnabled ?? true) {
      FlameAudio.play(file);
    }
  }

  void playMusic() {
    if (_settings?.musicEnabled ?? true) {
      // FlameAudio.bgm.play(Assets.music);
      // Commented out as we don't have the actual music file yet
    }
  }

  void stopMusic() {
    FlameAudio.bgm.stop();
  }
  
  void toggleSound(bool enabled) {
    _settings?.soundEnabled = enabled;
    _settings?.save();
  }

  void toggleMusic(bool enabled) {
    _settings?.musicEnabled = enabled;
    _settings?.save();
    if (enabled) {
      playMusic();
    } else {
      stopMusic();
    }
  }
  
  bool get isSoundEnabled => _settings?.soundEnabled ?? true;
  bool get isMusicEnabled => _settings?.musicEnabled ?? true;
}
