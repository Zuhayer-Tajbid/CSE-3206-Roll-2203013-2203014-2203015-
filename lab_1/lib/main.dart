import 'package:flutter/material.dart';
import 'students_page.dart';
import 'courses_page.dart';
import 'profile_page.dart';

void main() {
  runApp(const StudentPortal());
}

class StudentPortal extends StatelessWidget {
  const StudentPortal({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Portal',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
        scaffoldBackgroundColor: const Color(0xFFF4F5FA),
        cardTheme: CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        appBarTheme: const AppBarTheme(
          centerTitle: false,
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
      ),
      home: const DashboardPage(),
    );
  }
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  Widget statCard(BuildContext context, String title, String value,
      IconData icon, List<Color> gradient) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: gradient,
        ),
        boxShadow: [
          BoxShadow(
            color: gradient.last.withValues(alpha: 0.35),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 32, color: Colors.white),
          const SizedBox(height: 10),
          Text(value,
              style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.white)),
          const SizedBox(height: 2),
          Text(title,
              style: TextStyle(
                  fontSize: 13, color: Colors.white.withValues(alpha: 0.9))),
        ],
      ),
    );
  }

  Widget navTile(BuildContext context, IconData icon, String label,
      Widget page, Color color) {
    return ListTile(
      shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      leading: CircleAvatar(
        backgroundColor: color.withValues(alpha: 0.15),
        foregroundColor: color,
        child: Icon(icon),
      ),
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
      onTap: () {
        Navigator.pop(context);
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Portal",
            style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      drawer: Drawer(
        backgroundColor: Colors.white,
        child: SafeArea(
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.all(12),
                padding: const EdgeInsets.symmetric(
                    vertical: 28, horizontal: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF6C63FF), Color(0xFF3F3D9E)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.person, size: 30, color: Color(0xFF3F3D9E)),
                    ),
                    SizedBox(height: 14),
                    Text("John Doe",
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold)),
                    Text("CSE22001",
                        style: TextStyle(color: Colors.white70, fontSize: 13)),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              navTile(context, Icons.people, "Students", const StudentsPage(),
                  Colors.orange),
              navTile(context, Icons.menu_book, "Courses", const CoursesPage(),
                  Colors.teal),
              navTile(context, Icons.person, "Profile", const ProfilePage(),
                  Colors.indigo),
              const Spacer(),
              const Padding(
                padding: EdgeInsets.only(bottom: 20),
                child: Text("Student Portal v1.0",
                    style: TextStyle(color: Colors.grey)),
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Welcome back 👋",
                style:
                    TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text("Here's what's happening today.",
                style: TextStyle(color: Colors.grey.shade600)),
            const SizedBox(height: 24),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 3,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              children: [
                statCard(context, "Students", "120", Icons.people,
                    [const Color(0xFFFF9A5A), const Color(0xFFFF6A5A)]),
                statCard(context, "Courses", "8", Icons.menu_book,
                    [const Color(0xFF34D1BF), const Color(0xFF2A9D8F)]),
                statCard(context, "Teachers", "20", Icons.school,
                    [const Color(0xFF6C63FF), const Color(0xFF3F3D9E)]),
              ],
            ),
            const SizedBox(height: 28),
            const Text("Quick Access",
                style:
                    TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Card(
              child: Column(
                children: [
                  navTile(context, Icons.people, "View Students",
                      const StudentsPage(), Colors.orange),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  navTile(context, Icons.menu_book, "View Courses",
                      const CoursesPage(), Colors.teal),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  navTile(context, Icons.person, "My Profile",
                      const ProfilePage(), Colors.indigo),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
