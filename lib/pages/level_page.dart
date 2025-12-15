import 'package:flutter/material.dart';
import '../models/level.dart';
import '../services/api_service.dart';
import '../widgets/dark_card_tile.dart';
import 'level_form.dart';

class LevelPage extends StatefulWidget {
  const LevelPage({super.key});

  @override
  State<LevelPage> createState() => _LevelPageState();
}

class _LevelPageState extends State<LevelPage> {
  late Future<List<Level>> levels;
  final searchCtrl = TextEditingController();
  String keyword = '';

  @override
  void initState() {
    super.initState();
    levels = ApiService.getLevels();
    searchCtrl.addListener(() {
      setState(() => keyword = searchCtrl.text.trim().toLowerCase());
    });
  }

  void refresh() {
    setState(() {
      levels = ApiService.getLevels();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Levels')),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const LevelForm()),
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
                hintText: 'Search by level name...',
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Level>>(
              future: levels,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }

                final data = (snapshot.data ?? [])
                    .where((l) =>
                        keyword.isEmpty ||
                        l.nameLevel.toLowerCase().contains(keyword))
                    .toList();

                if (data.isEmpty) {
                  return const Center(child: Text('Data level kosong'));
                }

                return ListView.builder(
                  itemCount: data.length,
                  itemBuilder: (context, i) {
                    final l = data[i];
                    final avatar = l.nameLevel.isNotEmpty
                        ? l.nameLevel[0].toUpperCase()
                        : 'L';

                    return DarkCardTile(
                      avatarText: avatar,
                      title: l.nameLevel,
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.white70),
                            onPressed: () async {
                              final result = await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => LevelForm(level: l),
                                ),
                              );
                              if (result == true) refresh();
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete,
                                color: Colors.redAccent),
                            onPressed: () async {
                              await ApiService.deleteLevel(l.id);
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
