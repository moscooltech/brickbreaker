import 'package:flutter/material.dart';
import 'package:brick_breaker/game/brick_breaker_game.dart';
import 'package:brick_breaker/utils/audio_manager.dart';
import 'package:brick_breaker/utils/assets.dart';

class VictoryMenu extends StatelessWidget {
  final BrickBreakerGame game;

  const VictoryMenu({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    AudioManager().playSound(Assets.victory);
    
    return Center(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.black87,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.greenAccent, width: 2),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'VICTORY!',
              style: TextStyle(
                fontSize: 40,
                color: Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Score: ${game.score.value}',
              style: const TextStyle(fontSize: 24, color: Colors.white),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                game.overlays.remove('Victory');
                game.startGame(); // Restart level for now, or go next
              },
              child: const Text('REPLAY LEVEL'),
            ),
            const SizedBox(height: 10),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Back to main menu
              },
              child: const Text('EXIT TO MENU'),
            ),
          ],
        ),
      ),
    );
  }
}
