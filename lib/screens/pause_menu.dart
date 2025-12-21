import 'package:flutter/material.dart';
import 'package:brick_breaker/game/brick_breaker_game.dart';

class PauseMenu extends StatelessWidget {
  final BrickBreakerGame game;

  const PauseMenu({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.black87,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.blueAccent, width: 2),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'PAUSED',
              style: TextStyle(
                fontSize: 40,
                color: Colors.blue,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                game.overlays.remove('Pause');
                game.resumeEngine();
              },
              child: const Text('RESUME'),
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
