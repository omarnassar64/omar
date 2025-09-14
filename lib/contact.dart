import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Contact Me",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 30),

              GestureDetector(
                onTap: () => _launchURL("tel:+201033769234"),
                child: Row(
                  children: const [
                    Icon(Icons.phone, color: Colors.greenAccent, size: 30),
                    SizedBox(width: 15),
                    Text(
                      "+20 103 376 9234",
                      style: TextStyle(color: Colors.white, fontSize: 24),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),

              GestureDetector(
                onTap: () => _launchURL("http://www.linkedin.com/in/omar-nassar-/"),
                child: Row(
                  children: const [
                    Icon(Icons.link, color: Colors.blueAccent, size: 30),
                    SizedBox(width: 15),
                    Text(
                      "LinkedIn",
                      style: TextStyle(color: Colors.white, fontSize: 24),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),

              GestureDetector(
                onTap: () => _launchURL("mailto:omarprnass@gmail.com"),
                child: Row(
                  children: const [
                    Icon(Icons.email, color: Colors.redAccent, size: 30),
                    SizedBox(width: 15),
                    Text(
                      "omarprnass@gmail.com",
                      style: TextStyle(color: Colors.white, fontSize: 24),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),

              GestureDetector(
                onTap: () => _launchURL("https://github.com/omarnassar"),
                child: Row(
                  children: const [
                    Icon(Icons.code, color: Colors.white, size: 30),
                    SizedBox(width: 15),
                    Text(
                      "GitHub",
                      style: TextStyle(color: Colors.white, fontSize: 24),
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
