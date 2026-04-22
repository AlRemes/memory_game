import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import '../components/memory_game.dart';

class GameScreen extends StatelessWidget {
  final int level;

  const GameScreen({required this.level});

  int get pairCount {
    if (level == 1) return 4;
    if (level == 2) return 8;
    return 16;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SizedBox(
          width: 400, 
          height: 600, 
          child: GameWidget(
            game: MemoryGame(pairCount: pairCount, levelNumber: level),
          ),
        ),
      ),
    );
  }
}
