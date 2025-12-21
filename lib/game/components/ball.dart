import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'package:brick_breaker/game/brick_breaker_game.dart';
import 'package:brick_breaker/game/components/paddle.dart';
import 'package:brick_breaker/game/components/brick.dart';
import 'package:brick_breaker/utils/audio_manager.dart';
import 'package:brick_breaker/utils/assets.dart';

class Ball extends CircleComponent with CollisionCallbacks, HasGameRef<BrickBreakerGame> {
  Vector2 velocity;
  final double speed;

  Ball({
    required Vector2 position,
    required this.velocity,
    this.speed = 400,
  }) : super(
    position: position,
    radius: 10,
    anchor: Anchor.center,
    paint: Paint()..color = Colors.white,
  );

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    add(CircleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);
    position += velocity * dt;

    // Screen bounds collision
    if (position.x < radius) {
      velocity.x = -velocity.x;
      position.x = radius;
    } else if (position.x > gameRef.size.x - radius) {
      velocity.x = -velocity.x;
      position.x = gameRef.size.x - radius;
    }

    if (position.y < radius) {
      velocity.y = -velocity.y;
      position.y = radius;
    } else if (position.y > gameRef.size.y) {
      // Ball lost
      removeFromParent();
      gameRef.loseLife();
    }
  }

  @override
  void onCollisionStart(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollisionStart(intersectionPoints, other);

    if (other is Paddle) {
      velocity.y = -velocity.y;
      AudioManager().playSound(Assets.hit);
      
      // Add some angle based on where it hit the paddle
      final paddleCenter = other.position.x;
      final hitPoint = position.x;
      final difference = hitPoint - paddleCenter;
      
      // Adjust X velocity based on hit position (max +/- 300)
      velocity.x = difference * 5; 
      
      // Ensure minimum vertical speed so it doesn't get stuck moving horizontally
      if (velocity.y.abs() < 100) {
        velocity.y = velocity.y.sign * 100;
      }
      
    } else if (other is Brick) {
      // Simple bounce for now, can be improved
      // Determine if hit side or top/bottom
      // For simplicity in this MVP step, just invert Y
      velocity.y = -velocity.y;
      other.hit();
    }
  }
}
