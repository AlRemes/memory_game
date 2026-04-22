import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../components/game.dart';
import 'levelSelectionScreen.dart';

class StartScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GameScaffold(
      content: [
        Text("Memory Game", style: TextStyle(fontSize: 48)),
        SizedBox(height: 16),
        ElevatedButton(
          onPressed: () => Get.to(LevelSelectionScreen()),
          child: const Text(
            'Start',
            style: TextStyle(fontSize: 24),
          ),
        ),
      ],
    );
  }
}
