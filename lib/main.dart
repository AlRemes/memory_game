import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '/screens/startScreen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Preload emoji font by laying out a dummy emoji, so the cards dont show x when loading
  final tp = TextPainter(
    text: const TextSpan(
      text: "🍎🐶🚗🌙⭐🍀🔥🎵",
      style: TextStyle(fontSize: 32),
    ),
    textDirection: TextDirection.ltr,
  );
  tp.layout();

  runApp(GameApp());
}

class GameApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      home: StartScreen(),
    );
  }
}
