import 'package:flutter/material.dart';

class SkillsPage extends StatelessWidget {
  const SkillsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.indigo.shade900, Colors.black87],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 50),

          // Title
          const Text(
            "Skills",
            style: TextStyle(
              color: Colors.white,
              fontSize: 36,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 60),  

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSkillCard(
                width: screenWidth * 0.25,
                title: "Programming",
                items: const [
                  "C & C++ (including C++ Libraries)",
                  "Dart",
                  "Problem Solving",
                  "Object-Oriented Programming (OOP)",
                  "Cross platforms (Flutter)",
                  "Python",
                ],
              ),
              const SizedBox(width: 20),

              _buildSkillCard(
                width: screenWidth * 0.25,
                title: "Soft Skills",
                items: const [
                  "Teamwork",
                  "Communication",
                  "Adaptability",
                  "Time Management",
                  "Critical Thinking",
                  "Self Learning",
                ],
              ),
              const SizedBox(width: 20),

              
              _buildSkillCard(
                width: screenWidth * 0.25,
                title: "Languages",
                items: const [
                  "Arabic (Native)",
                  "English (Professional Working Proficiency)",
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSkillCard({
    required double width,
    required String title,
    required List<String> items,
  }) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          ...items.map(
            (skill) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Text(
                "• $skill",
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 15,
                  height: 1.4,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
