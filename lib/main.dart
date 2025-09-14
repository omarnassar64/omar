import 'package:flutter/material.dart';
import 'package:portfolio/contact.dart';
import 'education_page.dart';
import 'projects_page.dart';
import 'skills_page.dart';
import 'work_exp_page.dart';
import 'cover_page.dart';
import 'about_page.dart';

void main() {
  runApp(MyPortfolioApp());
}

class MyPortfolioApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PortfolioHome(),
    );
  }
}

class PortfolioHome extends StatefulWidget {
  @override
  State<PortfolioHome> createState() => _PortfolioHomeState();
}

class _PortfolioHomeState extends State<PortfolioHome> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  final List<Widget> _pages = [
    CoverPage(),
    AboutPage(),
    EducationPage(),
    SkillsPage(),
    ExperiencePage(),
    ProjectsPage(),
    ContactPage()
  ];

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _controller.nextPage(
        duration: Duration(milliseconds: 500),
        curve: Curves.easeInOutCubic,  
      );
    }
  }

  void _prevPage() {
    if (_currentPage > 0) {
      _controller.previousPage(
        duration: Duration(milliseconds: 500),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: Alignment.center,
        children: [
          PageView(
            controller: _controller,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            children: _pages,
          ),
          // سهم شمال
          if (_currentPage > 0)
            Positioned(
              left: 20,
              child: IconButton(
                icon: const Icon(Icons.arrow_back_ios,
                    color: Colors.white, size: 30),
                onPressed: _prevPage,
              ),
            ),
          if (_currentPage < _pages.length - 1)
            Positioned(
              right: 20,
              child: IconButton(
                icon: const Icon(Icons.arrow_forward_ios,
                    color: Colors.white, size: 30),
                onPressed: _nextPage,
              ),
            ),
        ],
      ),
    );
  }
}
