import 'dart:async';
import 'dart:math';
import 'package:flame/game.dart';
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:get/get.dart';

import 'card.dart';
import '../screens/resultScreen.dart';

class MemoryGame extends FlameGame with TapCallbacks {
  final int pairCount;
  final int levelNumber;

  late DateTime startTime;
  DateTime? endTime;

  MemoryCard? firstCard;
  MemoryCard? secondCard;

  bool inputLocked = false;

  MemoryGame({required this.pairCount, required this.levelNumber})
    : super(
        camera: CameraComponent.withFixedResolution(width: 400, height: 600),
      );

  final List<String> emojis = [
    "🍎",
    "🐶",
    "🚗",
    "🌙",
    "⭐",
    "🍀",
    "🔥",
    "🎵",
    "⚽",
    "🎲",
    "🎁",
    "🍉",
  ];

  @override
  Future<void> onLoad() async {
    startTime = DateTime.now();

    final selected = emojis.take(pairCount).toList();
    final deck = [...selected, ...selected];
    deck.shuffle(Random());

    final int cardCount = deck.length;

    // 1. Compute best columns (full rows, balanced grid)
    int columns = _bestColumnCount(cardCount);
    int rows = cardCount ~/ columns;

    // 2. Spacing independent of card size
    final double spacing = size.x * 0.02;

    // 3. Compute card size so grid fits
    final double cardSize = min(
      (size.x - (columns - 1) * spacing) / columns,
      (size.y - (rows - 1) * spacing) / rows,
    );

    // 4. Compute total grid size
    final gridWidth = columns * cardSize + (columns - 1) * spacing;
    final gridHeight = rows * cardSize + (rows - 1) * spacing;

    // 5. Center grid
    final startX = (size.x - gridWidth) / 2;
    final startY = (size.y - gridHeight) / 2;

    // 6. Add cards
    for (int i = 0; i < deck.length; i++) {
      int row = i ~/ columns;
      int col = i % columns;

      add(
        MemoryCard(
          value: deck[i],
          position: Vector2(
            startX + col * (cardSize + spacing),
            startY + row * (cardSize + spacing),
          ),
          size: Vector2(cardSize, cardSize),
        ),
      );
    }
  }

  // Helper: find best grid shape
  int _bestColumnCount(int cardCount) {
    int best = 1;
    int bestDiff = 999;

    for (int c = 2; c <= cardCount; c++) {
      if (cardCount % c == 0) {
        int r = cardCount ~/ c;
        int diff = (c - r).abs();
        if (diff < bestDiff) {
          bestDiff = diff;
          best = c;
        }
      }
    }

    return best;
  }

  // Called by MemoryCard
  void onCardTapped(MemoryCard card) {
    if (inputLocked) return;
    if (card.isFaceUp || card.isMatched) return;

    card.isFaceUp = true;

    if (firstCard == null) {
      firstCard = card;
      return;
    }

    if (secondCard == null) {
      secondCard = card;
      _checkMatch();
    }
  }

  void _checkMatch() {
    if (firstCard == null || secondCard == null) return;

    if (firstCard!.value == secondCard!.value) {
      // Match
      firstCard!.isMatched = true;
      secondCard!.isMatched = true;

      firstCard = null;
      secondCard = null;

      _checkGameComplete();
    } else {
      // Not a match → flip back
      inputLocked = true;

      Future.delayed(const Duration(seconds: 1), () {
        firstCard!.isFaceUp = false;
        secondCard!.isFaceUp = false;

        firstCard = null;
        secondCard = null;

        inputLocked = false;
      });
    }
  }

  void _checkGameComplete() {
    final cards = children.whereType<MemoryCard>();
    final allMatched = cards.every((c) => c.isMatched);

    if (allMatched) {
      endTime = DateTime.now();
      final elapsed = endTime!.difference(startTime).inMilliseconds;

      _saveScore(elapsed);
      _saveLevelUnlock();
      _goToResultScreen(elapsed);
    }
  }

  Future<void> _saveScore(int milliseconds) async {
    final prefs = await SharedPreferences.getInstance();
    final key = "level_${levelNumber}_scores";

    List<String> times = prefs.getStringList(key) ?? [];
    times.add(milliseconds.toString());

    times.sort((a, b) => int.parse(a).compareTo(int.parse(b)));

    if (times.length > 10) {
      times = times.sublist(0, 10);
    }

    await prefs.setStringList(key, times);
  }

  void _goToResultScreen(int milliseconds) {
    Get.to(ResultScreen(level: levelNumber, timeMs: milliseconds));
  }

  Future<void> _saveLevelUnlock() async {
    final prefs = await SharedPreferences.getInstance();
    final key = "level_${levelNumber}_completed";
    await prefs.setBool(key, true);
  }
}
