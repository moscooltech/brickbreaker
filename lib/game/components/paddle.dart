import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';
import 'package:brick_breaker/game/brick_breaker_game.dart';
import 'package:brick_breaker/utils/assets.dart';

class Paddle extends PositionComponent with DragCallbacks, HasGameRef<BrickBreakerGame>, CollisionCallbacks {
  late final RectangleHitbox hitbox;
  
  Paddle({required Vector2 position}) : super(
    position: position,
    size: Vector2(100, 20),
    anchor: Anchor.center,
  );

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    
    // Visual representation (using a simple rect for now, can be replaced with sprite)
    // We will use a Paint for the paddle
    final paint = Paint()..color = const Color(0xFFE94560);
    
    add(RectangleHitbox());
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    canvas.drawRRect(
      RRect.fromRectAndRadius(size.toRect(), const Radius.circular(10)),
      Paint()..color = const Color(0xFFE94560),
    );
  }

  @override
  void onDragUpdate(DragUpdateEvent event) {
    // Move paddle with drag
    position.x += event.localDelta.x;
    
    // Clamp to screen bounds
    // Assuming game width is fixed or we use gameRef.size
    final halfWidth = size.x / 2;
    position.x = position.x.clamp(halfWidth, gameRef.size.x - halfWidth);
  }
}
