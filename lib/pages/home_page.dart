import 'package:flutter/material.dart';
import 'price_page.dart';
import 'curriculum_page.dart';
import 'level_page.dart';
import 'class_page.dart';
import 'waktu_page.dart';
import 'program_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int idx = 0;

  final pages = const [
    PricePage(),
    CurriculumPage(),
    LevelPage(),
    ClassPage(),
    WaktuPage(),
    ProgramPage(), 
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[idx],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF0B1220),
        selectedItemColor: const Color(0xFF1E88E5),
        unselectedItemColor: Colors.white54,
        currentIndex: idx,
        onTap: (v) => setState(() => idx = v),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.attach_money),
            label: 'Price',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.book),
            label: 'Curriculum',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.timeline),
            label: 'Level',
          ),
                    BottomNavigationBarItem(
            icon: Icon(Icons.school),
            label: 'Class',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.schedule),
            label: 'Waktu',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.apps),
            label: 'Program',
          ),
        ],
      ),
    );
  }
}
