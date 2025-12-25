import 'package:flutter/material.dart';
import 'package:task_enr_abdrahman/Widget/stars_row.dart';
import 'package:task_enr_abdrahman/models/level_model.dart';

class PentagonClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.moveTo(size.width * 0.5, 0);
    path.lineTo(size.width, size.height * 0.4);
    path.lineTo(size.width * 0.8, size.height);
    path.lineTo(size.width * 0.2, size.height);
    path.lineTo(0, size.height * 0.4);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class LevelItem extends StatelessWidget {
  final LevelModel level;
  const LevelItem({super.key, required this.level});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        StarsRow(stars: level.stars),
        const SizedBox(height: 8),
        Expanded(
          child: ClipPath(
            clipper: PentagonClipper(),
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: level.locked
                    ? null
                    : LinearGradient(
                  colors: level.gradient,
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                color: level.locked ? Colors.white10 : null,
              ),
              child: Center(
                child: level.locked
                    ? const Icon(Icons.lock, color: Colors.white54, size: 28)
                    : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Level",
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                    Text(
                      level.number.toString().padLeft(2, '0'),
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}