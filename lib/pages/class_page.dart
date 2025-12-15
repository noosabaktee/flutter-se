import 'package:flutter/material.dart';
import '../models/class_model.dart';
import '../models/level.dart';
import '../services/api_service.dart';
import '../widgets/dark_card_tile.dart';

import 'class_form.dart';

class ClassPage extends StatefulWidget {
  const ClassPage({super.key});

  @override
  State<ClassPage> createState() => _ClassPageState();
}

class _ClassPageState extends State<ClassPage> {
  late Future<List<ClassModel>> classes;
  late Future<List<Level>> levels;
  final searchCtrl = TextEditingController();
  String keyword = '';

  @override
  void initState() {
    super.initState();
    classes = ApiService.getClasses();
    levels = ApiService.getLevels();
    searchCtrl.addListener(() {
      setState(() => keyword = searchCtrl.text.trim().toLowerCase());
    });
  }

  void refresh() {
    setState(() {
      classes = ApiService.getClasses();
      levels = ApiService.getLevels();
    });
  }

    String getLevelName(int levelId, List<Level> levels) {
    final level = levels.firstWhere(
      (l) => l.id == levelId,
      orElse: () => Level(id: 0, nameLevel: '-'),
    );
    return level.nameLevel;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Classes')),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ClassForm()),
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
                hintText: 'Search class...',
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<dynamic>>(
              future: Future.wait([classes, levels]),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }
                final classList = snapshot.data![0] as List<ClassModel>;
                final levelList = snapshot.data![1] as List<Level>;

                final data = classList
                    .where((c) =>
                        keyword.isEmpty ||
                        c.nameClass.toLowerCase().contains(keyword))
                    .toList();

                if (data.isEmpty) {
                  return const Center(child: Text('Data class kosong'));
                }

                return ListView.builder(
                  itemCount: data.length,
                  itemBuilder: (context, i) {
                    final c = data[i];
                    final avatar = c.nameClass.isNotEmpty
                        ? c.nameClass[0].toUpperCase()
                        : 'C';

                    return DarkCardTile(
                      avatarText: avatar,
                      title: c.nameClass,
                      subtitle: getLevelName(c.levelId, levelList),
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
                                      ClassForm(classModel: c),
                                ),
                              );
                              if (result == true) refresh();
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete,
                                color: Colors.redAccent),
                            onPressed: () async {
                              await ApiService.deleteClass(c.id);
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
