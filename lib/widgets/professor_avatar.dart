import 'package:flutter/material.dart';
import '../models/professor.dart';

class ProfessorAvatar extends StatelessWidget {
  final Professor professor;

  const ProfessorAvatar({
    super.key,
    required this.professor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 30,
          backgroundImage: AssetImage(professor.imagePath),
        ),
        const SizedBox(height: 8),
        Text(
          professor.name,
          style: const TextStyle(
            fontSize: 10,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}