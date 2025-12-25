import 'package:flutter/material.dart';

class StarsRow extends StatelessWidget {
  final int stars;
  const StarsRow({super.key, required this.stars});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        3,
            (index) => Icon(
          Icons.star,
          size: 16,
          color: index < stars ? Colors.amber : Colors.white24,
        ),
      ),
    );
  }
}