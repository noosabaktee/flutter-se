import 'package:flutter/material.dart';

import '../models/price.dart';
import '../models/level.dart';
import '../models/class_model.dart';
import '../services/api_service.dart';
import '../widgets/dark_card_tile.dart';
import 'price_form.dart';

class PricePage extends StatefulWidget {
  const PricePage({super.key});

  @override
  State<PricePage> createState() => _PricePageState();
}

class _PricePageState extends State<PricePage> {
  late Future<List<Price>> prices;

  // lookup maps
  Map<int, String> levelMap = {};
  Map<int, String> classMap = {};
  bool metaLoaded = false;

  final searchCtrl = TextEditingController();
  String keyword = '';

  @override
  void initState() {
    super.initState();
    prices = ApiService.getPrices();
    loadMeta();

    searchCtrl.addListener(() {
      setState(() {
        keyword = searchCtrl.text.trim().toLowerCase();
      });
    });
  }

  /// ===== LOAD LEVEL & CLASS SEKALI =====
  Future<void> loadMeta() async {
    final List<Level> levels = await ApiService.getLevels();
    final List<ClassModel> classes = await ApiService.getClasses();

    levelMap = {
      for (var l in levels) l.id: l.nameLevel,
    };

    classMap = {
      for (var c in classes) c.id: c.nameClass,
    };

    setState(() {
      metaLoaded = true;
    });
  }

  void refresh() {
    setState(() {
      prices = ApiService.getPrices();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Prices'),
      ),

      /// ===== ADD BUTTON =====
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const PriceForm(),
            ),
          );

          if (result == true) refresh();
        },
        child: const Icon(Icons.add),
      ),

      body: Column(
        children: [
          /// ===== SEARCH BAR =====
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: searchCtrl,
              decoration: const InputDecoration(
                hintText: 'Search by level / class / price...',
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),

          /// ===== LIST =====
          Expanded(
            child: FutureBuilder<List<Price>>(
              future: prices,
              builder: (context, snapshot) {
                if (snapshot.connectionState ==
                    ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Text(
                      'Error: ${snapshot.error}',
                    ),
                  );
                }

                if (!metaLoaded) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                final rawData = snapshot.data ?? [];

                final data = rawData.where((p) {
                  final levelName =
                      levelMap[p.levelId] ?? '';
                  final className =
                      classMap[p.classId] ?? '';
                  final text =
                      '${levelName.toLowerCase()} ${className.toLowerCase()} ${p.price}';

                  return keyword.isEmpty ||
                      text.contains(keyword);
                }).toList();

                if (data.isEmpty) {
                  return const Center(
                    child: Text('Data price kosong'),
                  );
                }

                return ListView.builder(
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    final p = data[index];

                    final levelName =
                        levelMap[p.levelId] ?? 'Unknown Level';
                    final className =
                        classMap[p.classId] ?? 'Unknown Class';

                    return DarkCardTile(
                      avatarText: 'Rp',
                      title: 'Rp ${p.price}',
                      subtitle: '$levelName • $className',
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          /// ===== EDIT =====
                          IconButton(
                            icon: const Icon(
                              Icons.edit,
                              color: Colors.white70,
                            ),
                            onPressed: () async {
                              final result =
                                  await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      PriceForm(price: p),
                                ),
                              );

                              if (result == true) refresh();
                            },
                          ),

                          /// ===== DELETE =====
                          IconButton(
                            icon: const Icon(
                              Icons.delete,
                              color: Colors.redAccent,
                            ),
                            onPressed: () async {
                              await ApiService.deletePrice(
                                  p.id);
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
