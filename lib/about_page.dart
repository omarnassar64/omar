import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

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
          constraints: BoxConstraints(
            maxHeight: screenHeight * 0.7,
          ),
          width: MediaQuery.of(context).size.width * 0.85,
          padding: const EdgeInsets.all(40),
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
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
               Expanded(
                flex: 1,
                child: Icon(
                  Icons.developer_mode ,
                  color: Colors.blueAccent,
                  size: 90,
                ),
              ),
              const SizedBox(width: 40),
              Expanded(
                flex: 3,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "About Me",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "I'm Omar Nassar, a passionate Flutter developer with a focus on building "
                      "mobile and web applications that combine performance with elegant design. "
                      "My journey into development started with curiosity, and grew into a drive "
                      "to deliver digital experiences that feel intuitive and engaging.",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 20,
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "⚡ Highlights:",
                      style: TextStyle(
                        color: Colors.blueAccent,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    RichText(
                      text: const TextSpan(
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 18,
                          height: 1.6,
                        ),
                        children: [
                          TextSpan(text: "• Expertise in "),
                          TextSpan(
                              text: "Flutter",
                              style: TextStyle(fontWeight: FontWeight.bold , color: Colors.indigo)),
                          TextSpan(text: " and "),
                          TextSpan(
                              text: "Dart",
                              style: TextStyle(fontWeight: FontWeight.bold , color: Colors.indigo)),
                          TextSpan(text: ".\n"),
                          TextSpan(
                              text:
                                  "• Strong experience with Firebase, REST APIs, and state management.\n"),
                          TextSpan(text: "• Committed to "),
                          TextSpan(
                              text: "Clean Architecture",
                              style: TextStyle(fontWeight: FontWeight.bold , color: Colors.indigo) ),
                          TextSpan(text: " and scalable solutions.\n"),
                          TextSpan(
                              text: "• Dedicated to delivering user-centered apps with "),
                          TextSpan(
                              text: "Smooth UI/UX",
                              style: TextStyle(fontWeight: FontWeight.bold , color: Colors.indigo)),
                          TextSpan(text: "."),
                        ],
                      ),
                    ),
                    const SizedBox(height: 30),
                    ElevatedButton.icon(
                      onPressed: () {
                        // TODO: link your CV here
                        // launchUrl(Uri.parse("https://your-cv-link.com"));
                      },
                      icon: const Icon(Icons.picture_as_pdf, color: Colors.white),
                      label: const Text(
                        "View My CV",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        padding: const EdgeInsets.symmetric(
                            vertical: 12, horizontal: 25),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
