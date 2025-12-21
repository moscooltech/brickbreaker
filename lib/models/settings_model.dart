import 'package:shared_preferences/shared_preferences.dart';

class SettingsModel {
  static const String _kSoundKey = 'sound_enabled';
  static const String _kMusicKey = 'music_enabled';

  bool soundEnabled = true;
  bool musicEnabled = true;

  SettingsModel({this.soundEnabled = true, this.musicEnabled = true});

  static Future<SettingsModel> load() async {
    final prefs = await SharedPreferences.getInstance();
    return SettingsModel(
      soundEnabled: prefs.getBool(_kSoundKey) ?? true,
      musicEnabled: prefs.getBool(_kMusicKey) ?? true,
    );
  }

  Future<void> save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kSoundKey, soundEnabled);
    await prefs.setBool(_kMusicKey, musicEnabled);
  }
}
