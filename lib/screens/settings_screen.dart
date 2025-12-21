import 'package:flutter/material.dart';
import 'package:brick_breaker/utils/audio_manager.dart';
import 'package:brick_breaker/utils/assets.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late bool soundEnabled;
  late bool musicEnabled;

  @override
  void initState() {
    super.initState();
    soundEnabled = AudioManager().isSoundEnabled;
    musicEnabled = AudioManager().isMusicEnabled;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SETTINGS'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1A1A2E), Color(0xFF16213E)],
          ),
        ),
        child: Center(
          child: Container(
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Colors.black54,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SwitchListTile(
                  title: const Text('Sound Effects', style: TextStyle(color: Colors.white)),
                  value: soundEnabled,
                  onChanged: (value) {
                    setState(() {
                      soundEnabled = value;
                      AudioManager().toggleSound(value);
                    });
                  },
                ),
                SwitchListTile(
                  title: const Text('Music', style: TextStyle(color: Colors.white)),
                  value: musicEnabled,
                  onChanged: (value) {
                    setState(() {
                      musicEnabled = value;
                      AudioManager().toggleMusic(value);
                    });
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
