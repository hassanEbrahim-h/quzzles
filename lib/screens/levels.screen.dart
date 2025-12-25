import 'package:flutter/material.dart';
import 'package:task_enr_abdrahman/Widget/level_item.dart';
import 'package:task_enr_abdrahman/models/level_model.dart';

class LevelsScreen extends StatelessWidget {
  const LevelsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const levelColors = [
      [Color(0xFF8E2DE2), Color(0xFF4A00E0)],
      [Color(0xFF36D1DC), Color(0xFF5B86E5)],
      [Color(0xFFFF512F), Color(0xFFF09819)],
      [Color(0xFF00C9A7), Color(0xFF92FE9D)],
      [Color(0xFFFF5F9E), Color(0xFFFFC371)],
      [Color(0xFF7F7FD5), Color(0xFF86A8E7)],
    ];

    final List<LevelModel> levels = List.generate(16, (index) {
      bool isLocked = index >= 10;
      return LevelModel(
        number: index + 1,
        locked: isLocked,
        stars: isLocked ? 0 : (index % 3) + 1,
        gradient: levelColors[index % levelColors.length],
      );
    });

    return Scaffold(
      backgroundColor: const Color(0xFF2A1659),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Colors.white),
        title: const Text("Levels", style: TextStyle(color: Color(0xFF2ED2A3))),
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: levels.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 30,
          crossAxisSpacing: 20,
          childAspectRatio: 0.85,
        ),
        itemBuilder: (context, index) {
          return LevelItem(level: levels[index]);
        },
      ),
    );
  }
}