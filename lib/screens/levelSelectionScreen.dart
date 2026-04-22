import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../components/game.dart';
import 'gameScreen.dart';

class LevelSelectionScreen extends StatefulWidget {
  @override
  State<LevelSelectionScreen> createState() => _LevelSelectionScreenState();
}

class _LevelSelectionScreenState extends State<LevelSelectionScreen> {
  bool level1 = true; // always unlocked
  bool level2 = false;
  bool level3 = false;

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final prefs = await SharedPreferences.getInstance();

    level2 = prefs.getBool("level_1_completed") ?? false;
    level3 = prefs.getBool("level_2_completed") ?? false;

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return GameScaffold(
      content: [
        Text("Select Level", style: TextStyle(fontSize: 48)),
        SizedBox(height: 16),

        ElevatedButton(
          onPressed: () => Get.to(GameScreen(level: 1)),
          child: Text("Level 1 (4 pairs)", style: TextStyle(fontSize: 24)),
        ),
        SizedBox(height: 16),

        ElevatedButton(
          onPressed: level2 ? () => Get.to(GameScreen(level: 2)) : null,
          child: Text(
            level2 ? "Level 2 (8 pairs)" : "Level 2 (Locked)",
            style: TextStyle(fontSize: 24),
          ),
        ),
        SizedBox(height: 16),

        ElevatedButton(
          onPressed: level3 ? () => Get.to(GameScreen(level: 3)) : null,
          child: Text(
            level3 ? "Level 3 (16 pairs)" : "Level 3 (Locked)",
            style: TextStyle(fontSize: 24),
          ),
        ),
      ],
    );
  }
}
