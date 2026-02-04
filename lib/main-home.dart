import 'package:flutter/material.dart';
import 'package:flutter_application_1/util/vocal-page.dart';
import 'home-page.dart';
import '/util/timer-page.dart';
import '/util/note-page.dart';
class MainHome extends StatefulWidget {
  const MainHome({super.key});

  @override
  State<MainHome> createState() => _MainHomeState();
}

class _MainHomeState extends State<MainHome> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const HomePage(),
    const TimerPage(),
     const NotePage(),
    
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.checklist),
            label: 'To-Do',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.timer),
            label: 'Timer',
          ),
              BottomNavigationBarItem(
              icon: Icon(Icons.note),
              label: 'Notes',
            ),
        ],
      ),
    );
  }
}
