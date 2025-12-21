import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'package:brick_breaker/game/brick_breaker_game.dart';
import 'package:brick_breaker/game/components/paddle.dart';

enum PowerUpType { expandPaddle, multiBall, extraLife }

class PowerUp extends CircleComponent with CollisionCallbacks, HasGameRef<BrickBreakerGame> {
  final PowerUpType type;
  
  PowerUp({
    required Vector2 position,
    required this.type,
  }) : super(
    position: position,
    radius: 15,
    anchor: Anchor.center,
  );

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    add(CircleHitbox());
    
    // Visuals
    switch (type) {
      case PowerUpType.expandPaddle:
        paint = Paint()..color = Colors.greenAccent;
        break;
      case PowerUpType.multiBall:
        paint = Paint()..color = Colors.orangeAccent;
        break;
      case PowerUpType.extraLife:
        paint = Paint()..color = Colors.redAccent;
        break;
    }
  }

  @override
  void update(double dt) {
    super.update(dt);
    // Fall down
    position.y += 150 * dt;

    if (position.y > gameRef.size.y) {
      removeFromParent();
    }
  }

  @override
  void onCollisionStart(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollisionStart(intersectionPoints, other);

    if (other is Paddle) {
      removeFromParent();
      gameRef.applyPowerUp(type);
    }
  }
}
