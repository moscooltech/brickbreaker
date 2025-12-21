import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:brick_breaker/utils/app_theme.dart';
import 'package:brick_breaker/screens/main_menu_screen.dart';
import 'package:brick_breaker/utils/audio_manager.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Full screen and landscape mode
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  
  await AudioManager().init();

  runApp(const BrickBreakerApp());
}

class BrickBreakerApp extends StatelessWidget {
  const BrickBreakerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Brick Breaker',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const MainMenuScreen(),
    );
  }
}
