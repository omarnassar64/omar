import 'dart:io';
import 'package:flutter/material.dart';

class ProjectsPage extends StatelessWidget {
  const ProjectsPage({super.key});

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
      child: Center(
        child: Container(
          width: screenWidth * 0.9,
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.08),
            borderRadius: BorderRadius.circular(25),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.4),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Projects",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [
                  ProjectCard(
                    icon: Icons.login,
                    title: "Instagram Login UI",
                    description: "A modern UI clone of Instagram login page with responsive design.",
                    githubUrl: "https://github.com/your-username/instagram-login-ui",
                  ),
                  ProjectCard(
                    icon: Icons.shopping_cart,
                    title: "E-Commerce App",
                    description: "Cross-platform shopping app with product listing & cart features.",
                    githubUrl: "https://github.com/your-username/ecommerce-app",
                  ),
                  ProjectCard(
                    icon: Icons.movie,
                    title: "Movie App",
                    description: "App to browse trending movies with beautiful UI and smooth navigation.",
                    githubUrl: "https://github.com/your-username/movie-app",
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProjectCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final String githubUrl;

  const ProjectCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.githubUrl,
  });

  void _launchURL() {
    try {
      if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
        Process.run('cmd', ['/c', 'start', githubUrl]);
      } else {
        debugPrint("Open URL on mobile: $githubUrl");
      }
    } catch (e) {
      debugPrint("Could not launch $githubUrl: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _launchURL,
      child: Container(
        width: 220,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.12),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.blueAccent, size: 60),
            const SizedBox(height: 15),
            Text(
              title,
              style: const TextStyle(
                  color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Text(
              description,
              style: const TextStyle(color: Colors.white70, fontSize: 14, height: 1.4),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
