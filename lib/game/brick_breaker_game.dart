import 'dart:async';
import 'package:flame/game.dart';
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/collisions.dart';
import 'package:flutter/material.dart';
import 'package:brick_breaker/game/components/ball.dart';
import 'package:brick_breaker/game/components/brick.dart';
import 'package:brick_breaker/game/components/paddle.dart';
import 'package:brick_breaker/models/level_data.dart';
import 'package:brick_breaker/game/components/power_up.dart';
import 'dart:math';

class BrickBreakerGame extends FlameGame with HasCollisionDetection, TapDetector {
  final LevelData level;
  
  BrickBreakerGame({required this.level});
  
  late Paddle paddle;
  late Ball ball;
  
  final ValueNotifier<int> score = ValueNotifier(0);
  final ValueNotifier<int> lives = ValueNotifier(3);

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    
    camera.viewfinder.anchor = Anchor.topLeft;
    
    startGame();
  }

  void startGame() {
    // Clear existing
    children.whereType<Brick>().forEach((brick) => brick.removeFromParent());
    children.whereType<Ball>().forEach((ball) => ball.removeFromParent());
    children.whereType<Paddle>().forEach((paddle) => paddle.removeFromParent());

    loadLevel(level);
    spawnPaddle();
    spawnBall();
  }

  void loadLevel(LevelData level) {
    final brickWidth = size.x / level.columns;
    const brickHeight = 30.0;
    final startY = size.y * 0.1; // Top 10% padding

    for (int i = 0; i < level.grid.length; i++) {
      final typeIndex = level.grid[i];
      if (typeIndex == 0) continue;

      final row = i ~/ level.columns;
      final col = i % level.columns;

      final x = col * brickWidth + brickWidth / 2;
      final y = startY + row * brickHeight + brickHeight / 2;

      BrickType type = BrickType.normal;
      int hp = 1;
      
      if (typeIndex == 2) {
        type = BrickType.strong;
        hp = 2;
      } else if (typeIndex == 3) {
        type = BrickType.indestructible;
      }

      add(Brick(
        position: Vector2(x, y),
        type: type,
        hitPoints: hp,
      ));
    }
  }

  void spawnPaddle() {
    paddle = Paddle(position: Vector2(size.x / 2, size.y - 50));
    add(paddle);
  }

  void spawnBall() {
    ball = Ball(
      position: Vector2(size.x / 2, size.y - 80),
      velocity: Vector2(200, -200),
    );
    add(ball);
  }

  void checkLevelCompletion() {
    final bricks = children.whereType<Brick>().where((b) => b.type != BrickType.indestructible);
    if (bricks.isEmpty) {
      overlays.add('Victory');
      pauseEngine();
    }
  }

  void loseLife() {
    lives.value--;
    if (lives.value <= 0) {
      overlays.add('GameOver');
      pauseEngine();
    } else {
      // Reset ball and paddle
      ball.removeFromParent();
      paddle.removeFromParent();
      spawnPaddle();
      spawnBall();
    }
  }

  void addScore(int points) {
    score.value += points;
  }

  final random = Random();

  void spawnPowerUp(Vector2 position) {
    final type = PowerUpType.values[random.nextInt(PowerUpType.values.length)];
    add(PowerUp(position: position, type: type));
  }

  void applyPowerUp(PowerUpType type) {
    switch (type) {
      case PowerUpType.expandPaddle:
        paddle.size.x = 150;
        // Reset after 10 seconds
        Future.delayed(const Duration(seconds: 10), () {
          if (paddle.isMounted) paddle.size.x = 100;
        });
        break;
      case PowerUpType.multiBall:
        spawnBall();
        break;
      case PowerUpType.extraLife:
        lives.value++;
        break;
    }
  }

  @override
  Color backgroundColor() => const Color(0xFF1A1A2E);
}
