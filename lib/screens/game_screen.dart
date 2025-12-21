import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:brick_breaker/game/brick_breaker_game.dart';
import 'package:brick_breaker/widgets/score_card.dart';
import 'package:brick_breaker/screens/game_over_menu.dart';
import 'package:brick_breaker/screens/victory_menu.dart';
import 'package:brick_breaker/screens/pause_menu.dart';

import 'package:brick_breaker/models/level_data.dart';

class GameScreen extends StatefulWidget {
  final LevelData level;
  
  const GameScreen({super.key, required this.level});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late final BrickBreakerGame game;

  @override
  void initState() {
    super.initState();
    game = BrickBreakerGame(level: widget.level);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          GameWidget(
            game: game,
            overlayBuilderMap: {
              'GameOver': (context, game) => GameOverMenu(game: game as BrickBreakerGame),
              'Victory': (context, game) => VictoryMenu(game: game as BrickBreakerGame),
              'Pause': (context, game) => PauseMenu(game: game as BrickBreakerGame),
            },
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ValueListenableBuilder<int>(
                    valueListenable: game.score,
                    builder: (context, value, child) {
                      return ScoreCard(label: 'SCORE', value: value);
                    },
                  ),
                  ValueListenableBuilder<int>(
                    valueListenable: game.lives,
                    builder: (context, value, child) {
                      return ScoreCard(label: 'LIVES', value: value);
                    },
                  ),
                ],
              ),
            ),
          ),
          SafeArea(
            child: Align(
              alignment: Alignment.topRight,
              child: IconButton(
                icon: const Icon(Icons.pause, color: Colors.white),
                onPressed: () {
                  game.pauseEngine();
                  game.overlays.add('Pause');
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
