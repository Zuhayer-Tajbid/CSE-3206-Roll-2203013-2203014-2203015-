import 'package:flutter/material.dart';

class CoursesPage extends StatelessWidget {
  const CoursesPage({super.key});

  final List<Map<String, dynamic>> courses = const [
    {
      "name": "Data Structures",
      "icon": Icons.account_tree,
      "color": Color(0xFF6C63FF)
    },
    {
      "name": "Operating Systems",
      "icon": Icons.memory,
      "color": Color(0xFFFF6A5A)
    },
    {
      "name": "Database Systems",
      "icon": Icons.storage,
      "color": Color(0xFF34D1BF)
    },
    {
      "name": "Computer Networks",
      "icon": Icons.lan,
      "color": Color(0xFF4CB8FF)
    },
    {
      "name": "Software Engineering",
      "icon": Icons.build_circle,
      "color": Color(0xFFFFB84C)
    },
    {
      "name": "Artificial Intelligence",
      "icon": Icons.smart_toy,
      "color": Color(0xFFB56CFF)
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Courses",
            style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: courses.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 1.05,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemBuilder: (context, index) {
          final course = courses[index];
          final Color color = course["color"];
          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: color.withValues(alpha: 0.15)),
              boxShadow: [
                BoxShadow(
                  color: color.withValues(alpha: 0.12),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(course["icon"], color: color, size: 30),
                ),
                const SizedBox(height: 14),
                Text(
                  course["name"],
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 15),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
