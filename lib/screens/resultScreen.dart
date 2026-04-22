import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../components/game.dart';
import 'levelSelectionScreen.dart';

class ResultScreen extends StatefulWidget {
  final int level;
  final int timeMs;

  const ResultScreen({required this.level, required this.timeMs});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  List<int> bestTimes = [];

  @override
  void initState() {
    super.initState();
    _loadScores();
  }

  Future<void> _loadScores() async {
    final prefs = await SharedPreferences.getInstance();
    final key = "level_${widget.level}_scores";

    final list = prefs.getStringList(key) ?? [];
    setState(() {
      bestTimes = list.map(int.parse).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final seconds = (widget.timeMs / 1000).toStringAsFixed(2);

    return GameScaffold(
      content: [
        Text("Level ${widget.level} Complete!", style: TextStyle(fontSize: 48)),
        SizedBox(height: 16),
        Text("Your time: $seconds s", style: TextStyle(fontSize: 32)),
        SizedBox(height: 32),

        Text("Top 10 Fastest Times", style: TextStyle(fontSize: 28)),
        SizedBox(height: 16),

        ...bestTimes.map((t) {
          final s = (t / 1000).toStringAsFixed(2);
          return Text("$s s", style: TextStyle(fontSize: 24));
        }),

        SizedBox(height: 32),
        ElevatedButton(
          onPressed: () => Get.to(LevelSelectionScreen()),
          child: Text("Back to Levels", style: TextStyle(fontSize: 24)),
        ),
      ],
    );
  }
}
