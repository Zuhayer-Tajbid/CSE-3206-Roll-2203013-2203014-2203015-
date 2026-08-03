import 'package:flutter/material.dart';

class StudentsPage extends StatefulWidget {
  const StudentsPage({super.key});

  @override
  State<StudentsPage> createState() => _StudentsPageState();
}

class _StudentsPageState extends State<StudentsPage> {
  final List<Map<String, String>> students = const [
    {"name": "Alice", "id": "CSE22001", "dept": "CSE"},
    {"name": "Bob", "id": "CSE22002", "dept": "CSE"},
    {"name": "Charlie", "id": "CSE22003", "dept": "CSE"},
    {"name": "David", "id": "CSE22004", "dept": "CSE"},
  ];

  final List<Color> avatarColors = const [
    Color(0xFFFF6A5A),
    Color(0xFF34D1BF),
    Color(0xFF6C63FF),
    Color(0xFFFFB84C),
    Color(0xFF4CB8FF),
  ];

  String query = "";

  @override
  Widget build(BuildContext context) {
    final filtered = students
        .where((s) =>
            s["name"]!.toLowerCase().contains(query.toLowerCase()) ||
            s["id"]!.toLowerCase().contains(query.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Students",
            style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: TextField(
              onChanged: (v) => setState(() => query = v),
              decoration: InputDecoration(
                hintText: "Search students...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? Center(
                    child: Text("No students found",
                        style: TextStyle(color: Colors.grey.shade600)),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 8),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final student = filtered[index];
                      final color =
                          avatarColors[index % avatarColors.length];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          leading: CircleAvatar(
                            radius: 24,
                            backgroundColor: color.withValues(alpha: 0.15),
                            child: Text(
                              student["name"]![0],
                              style: TextStyle(
                                  color: color,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18),
                            ),
                          ),
                          title: Text(student["name"]!,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16)),
                          subtitle: Row(
                            children: [
                              Icon(Icons.badge_outlined,
                                  size: 14, color: Colors.grey.shade600),
                              const SizedBox(width: 4),
                              Text(student["id"]!),
                            ],
                          ),
                          trailing: Chip(
                            label: Text(student["dept"]!),
                            backgroundColor: color.withValues(alpha: 0.12),
                            labelStyle: TextStyle(
                                color: color, fontWeight: FontWeight.w600),
                            side: BorderSide.none,
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
