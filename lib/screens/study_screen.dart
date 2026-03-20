import 'package:flutter/material.dart';
import '../models/professor.dart';
import '../widgets/faculty_card.dart';
import '../widgets/professor_avatar.dart';
import '../widgets/stat_card.dart';

class StudyScreen extends StatelessWidget {
  const StudyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final professors = [
      Professor(
        name: 'Albus',
        imagePath: 'assets/images/albus.png',
      ),
      Professor(
        name: 'Minerva',
        imagePath: 'assets/images/minerva.png',
      ),
      Professor(
        name: 'Severus',
        imagePath: 'assets/images/snape.png',
      ),
      Professor(
        name: 'Rubeus',
        imagePath: 'assets/images/hagrid.png',
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 60),
              const Text(
                'Study',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 25),
              const Text(
                'Professors of Hogwarts',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 15),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: professors
                      .map(
                        (professor) => Padding(
                      padding: const EdgeInsets.only(right: 15),
                      child: ProfessorAvatar(professor: professor),
                    ),
                  )
                      .toList(),
                ),
              ),
              const SizedBox(height: 30),
              const FacultyCard(
                title: 'Gryffindor Faculty',
                imagePath: 'assets/images/common_room.png',
              ),
              const SizedBox(height: 20),
              const Row(
                children: [
                  Expanded(
                    child: StatCard(
                      title: 'Library',
                      color: Color(0xFF1E2A4A),
                    ),
                  ),
                  SizedBox(width: 15),
                  Expanded(
                    child: StatCard(
                      title: 'Your schedule',
                      color: Color(0xFF2D2D2D),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}