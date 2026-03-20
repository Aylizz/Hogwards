import 'package:flutter/material.dart';
import '../models/professor.dart';
import '../widgets/faculty_card.dart';
import '../widgets/professor_avatar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Study',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 20),

              SizedBox(
                height: 100,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: professors.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 15),
                  itemBuilder: (context, index) {
                    return ProfessorAvatar(
                      professor: professors[index],
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),

              const FacultyCard(
                title: 'Gryffindor Faculty',
                imagePath: 'assets/images/common_room.png',
              ),
            ],
          ),
        ),
      ),
    );
  }
}