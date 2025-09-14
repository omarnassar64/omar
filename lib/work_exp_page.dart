import 'package:flutter/material.dart';

class ExperiencePage extends StatelessWidget {
  const ExperiencePage({super.key});

  Widget buildExperienceCard({
    required String title,
    required String company,
    required String date,
    required List<String> responsibilities,
    required List<String> skills,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 30),
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.blueAccent,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                date,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),

          Text(
            company,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 15),

          ...responsibilities.map(
            (res) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("• ",
                      style: TextStyle(color: Colors.white70, fontSize: 16)),
                  Expanded(
                    child: Text(
                      res,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 15),

          const Text(
            "Key Skills:",
            style: TextStyle(
              color: Colors.blueAccent,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          Wrap(
            spacing: 10,
            runSpacing: 8,
            children: skills
                .map((skill) => Chip(
                      label: Text(skill),
                      backgroundColor: Colors.blueAccent.withOpacity(0.2),
                      labelStyle: const TextStyle(color: Colors.indigo),
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Professional Experience",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 40),

              buildExperienceCard(
                title: "C++ Programming Intern",
                company: "Code Alpha (Remote)",
                date: "Apr 2025",
                responsibilities: [
                  "Engaged in hands-on C++ programming tasks to strengthen practical coding proficiency.",
                  "Applied core programming concepts to develop and debug applications as part of structured learning modules.",
                  "Collaborated on project-oriented challenges to gain deeper understanding of software development workflows.",
                ],
                skills: [
                  "C++",
                  "Problem Solving",
                  "OOP",
                  "Code Debugging",
                  "Software Development Fundamentals",
                ],
              ),

              buildExperienceCard(
                title: "Flutter App Development Intern",
                company:
                    "Digital Egypt Pioneers Initiative (DEPI), Alexandria, Egypt",
                date: "Jun 2025 – Present",
                responsibilities: [
                  "Participated in a structured internship focused on cross-platform mobile app development using Flutter and Dart.",
                  "Gained hands-on experience in designing responsive UIs, integrating real-time data, and implementing clean architecture.",
                  "Collaborated in agile teams to build applications compatible with both Android and iOS platforms.",
                  "Followed industry best practices in mobile development, version control, and UI/UX design.",
                ],
                skills: [
                  "Flutter",
                  "Dart",
                  "Cross-Platform Development",
                  "Responsive UI",
                  "REST APIs",
                  "Firebase",
                  "App Architecture",
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
