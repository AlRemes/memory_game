import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';
import 'memory_game.dart';

class MemoryCard extends PositionComponent with TapCallbacks {
  final String value;
  bool isFaceUp = false;
  bool isMatched = false;

  MemoryCard({
    required this.value,
    required Vector2 position,
    required Vector2 size,
  }) {
    this.position = position;
    this.size = size;
  }

  @override
  void render(Canvas canvas) {
    final paint = Paint()
      ..color = isFaceUp || isMatched ? Colors.white : Colors.blue;

    canvas.drawRect(size.toRect(), paint);

    if (isFaceUp || isMatched) {
      final textPainter = TextPainter(
        text: TextSpan(
          text: value,
          style: const TextStyle(fontSize: 32, color: Colors.black),
        ),
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(size.x / 2 - textPainter.width / 2,
            size.y / 2 - textPainter.height / 2),
      );
    }
  }

  @override
  void onTapDown(TapDownEvent event) {
    final game = findGame() as MemoryGame;
    game.onCardTapped(this);
  }
}
