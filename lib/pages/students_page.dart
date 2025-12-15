import 'package:flutter/material.dart';
import '../models/students.dart';
import '../services/api_service.dart';
import '../widgets/dark_card_tile.dart';
import 'students_form.dart';

class StudentsPage extends StatefulWidget {
  const StudentsPage({super.key});

  @override
  State<StudentsPage> createState() => _StudentsPageState();
}

class _StudentsPageState extends State<StudentsPage> {
  late Future<List<Student>> students;
  final searchCtrl = TextEditingController();
  String keyword = '';

  @override
  void initState() {
    super.initState();
    students = ApiService.getStudents();
    searchCtrl.addListener(() {
      setState(() {
        keyword = searchCtrl.text.trim().toLowerCase();
      });
    });
  }

  void refresh() {
    setState(() {
      students = ApiService.getStudents();
    });
  }

  @override
  void dispose() {
    searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Students')),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const StudentsForm()),
          );
          if (result == true) refresh();
        },
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: searchCtrl,
              decoration: const InputDecoration(
                hintText: 'Search by name...',
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Student>>(
              future: students,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Text('Error: ${snapshot.error}'),
                  );
                }

                final list = (snapshot.data ?? [])
                    .where((s) =>
                        keyword.isEmpty ||
                        s.fullName.toLowerCase().contains(keyword))
                    .toList();

                if (list.isEmpty) {
                  return const Center(
                    child: Text('Data siswa masih kosong'),
                  );
                }

                return ListView.builder(
                  itemCount: list.length,
                  itemBuilder: (context, i) {
                    final student = list[i];
                    final avatar = student.fullName.isNotEmpty
                        ? student.fullName[0].toUpperCase()
                        : 'S';

                    return DarkCardTile(
                      avatarText: avatar,
                      title: student.fullName,
                      subtitle: student.email,
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.white70),
                            onPressed: () async {
                              final result = await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      StudentsForm(student: student),
                                ),
                              );
                              if (result == true) refresh();
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete,
                                color: Colors.redAccent),
                            onPressed: () async {
                              await ApiService.deleteStudent(student.id);
                              refresh();
                            },
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
