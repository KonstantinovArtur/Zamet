import 'package:flutter/material.dart';
import 'welcome_screen.dart';
import 'home_screen.dart';
import 'atlantis_screen.dart';
import 'organizer_screen.dart';
import 'course_screen.dart';


class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Widget btn(String title, Widget page) {
      return SizedBox(
        height: 52,
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => page));
          },
          style: ElevatedButton.styleFrom(
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          ),
          child: Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Меню')),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            btn('1 Стр', const WelcomeScreen()),
            const SizedBox(height: 12),
            btn('2 Стр', const HomeScreen()),
            const SizedBox(height: 12),
            btn('3 Стр', const AtlantisScreen()),
            const SizedBox(height: 12),
            btn('4 Стр', const OrganizerScreen()),
            const SizedBox(height: 12),
            btn('5 Стр', const CourseScreen()),
          ],
        ),
      ),
    );
  }
}

class _StubPage extends StatelessWidget {
  const _StubPage();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Page 5 — coming soon')),
    );
  }
}
