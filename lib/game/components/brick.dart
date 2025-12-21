import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'package:brick_breaker/game/brick_breaker_game.dart';
import 'package:brick_breaker/utils/audio_manager.dart';
import 'package:brick_breaker/utils/assets.dart';

enum BrickType { normal, strong, indestructible, explosive }

class Brick extends PositionComponent with CollisionCallbacks, HasGameRef<BrickBreakerGame> {
  final BrickType type;
  int hitPoints;
  
  Brick({
    required Vector2 position,
    required this.type,
    this.hitPoints = 1,
  }) : super(
    position: position,
    size: Vector2(60, 30),
    anchor: Anchor.center,
  );

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    add(RectangleHitbox());
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    
    Color color;
    switch (type) {
      case BrickType.normal:
        color = Colors.green;
        break;
      case BrickType.strong:
        color = hitPoints == 2 ? Colors.orange : Colors.red;
        break;
      case BrickType.indestructible:
        color = Colors.grey;
        break;
      case BrickType.explosive:
        color = Colors.purple;
        break;
    }
    
    canvas.drawRRect(
      RRect.fromRectAndRadius(size.toRect(), const Radius.circular(4)),
      Paint()..color = color,
    );
  }

  void hit() {
    if (type == BrickType.indestructible) return;

    hitPoints--;
    if (hitPoints <= 0) {
      removeFromParent();
      AudioManager().playSound(Assets.breakBrick);
      gameRef.addScore(100);
      gameRef.checkLevelCompletion();
      
      // 20% chance to drop powerup
      if (gameRef.random.nextDouble() < 0.2) {
        gameRef.spawnPowerUp(position);
      }
    }
  }
}
