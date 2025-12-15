import 'package:flutter/material.dart';
import '../models/curriculum.dart';
import '../services/api_service.dart';
import '../widgets/dark_card_tile.dart';
import 'curriculum_form.dart';

class CurriculumPage extends StatefulWidget {
  const CurriculumPage({super.key});

  @override
  State<CurriculumPage> createState() => _CurriculumPageState();
}

class _CurriculumPageState extends State<CurriculumPage> {
  late Future<List<Curriculum>> curriculums;
  final searchCtrl = TextEditingController();
  String keyword = '';

  @override
  void initState() {
    super.initState();
    curriculums = ApiService.getCurriculums();
    searchCtrl.addListener(() {
      setState(() => keyword = searchCtrl.text.trim().toLowerCase());
    });
  }

  void refresh() {
    setState(() {
      curriculums = ApiService.getCurriculums();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Curriculums')),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CurriculumForm()),
          );
          if (result == true) refresh();
        },
        child: const Icon(Icons.add),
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
            child: FutureBuilder<List<Curriculum>>(
              future: curriculums,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }

                final data = (snapshot.data ?? [])
                    .where((c) =>
                        keyword.isEmpty ||
                        c.nameCurriculum.toLowerCase().contains(keyword))
                    .toList();

                if (data.isEmpty) {
                  return const Center(child: Text('Data curriculum kosong'));
                }

                return ListView.builder(
                  itemCount: data.length,
                  itemBuilder: (context, i) {
                    final c = data[i];
                    final avatar = c.nameCurriculum.isNotEmpty
                        ? c.nameCurriculum[0].toUpperCase()
                        : 'C';

                    return DarkCardTile(
                      avatarText: avatar,
                      title: c.nameCurriculum,
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.white70),
                            onPressed: () async {
                              final result = await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => CurriculumForm(curriculum: c),
                                ),
                              );
                              if (result == true) refresh();
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.redAccent),
                            onPressed: () async {
                              await ApiService.deleteCurriculum(c.id);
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
