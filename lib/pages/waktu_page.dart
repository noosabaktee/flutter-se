import 'package:flutter/material.dart';
import '../models/waktu.dart';
import '../services/api_service.dart';
import '../widgets/dark_card_tile.dart';
import 'waktu_form.dart';

class WaktuPage extends StatefulWidget {
  const WaktuPage({super.key});

  @override
  State<WaktuPage> createState() => _WaktuPageState();
}

class _WaktuPageState extends State<WaktuPage> {
  late Future<List<Waktu>> times;
  final searchCtrl = TextEditingController();
  String keyword = '';

  @override
  void initState() {
    super.initState();
    times = ApiService.getTimes();
    searchCtrl.addListener(() {
      setState(() => keyword = searchCtrl.text.toLowerCase());
    });
  }

  void refresh() {
    setState(() {
      times = ApiService.getTimes();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Waktu')),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const WaktuForm()),
          );
          if (result == true) refresh();
        },
      ),
      body: FutureBuilder<List<Waktu>>(
        future: times,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = (snapshot.data ?? [])
              .where((t) =>
                  keyword.isEmpty ||
                  t.nameTime.toLowerCase().contains(keyword))
              .toList();

          if (data.isEmpty) {
            return const Center(child: Text('Data waktu kosong'));
          }

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, i) {
              final t = data[i];
              return DarkCardTile(
                avatarText: t.nameTime[0],
                title: t.nameTime,
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.white70),
                      onPressed: () async {
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => WaktuForm(waktu: t),
                          ),
                        );
                        if (result == true) refresh();
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.redAccent),
                      onPressed: () async {
                        await ApiService.deleteTime(t.id);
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
    );
  }
}
