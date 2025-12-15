import 'package:flutter/material.dart';
import '../models/admins.dart';
import '../services/api_service.dart';
import '../widgets/dark_card_tile.dart';
import 'admins_form.dart';

class AdminsPage extends StatefulWidget {
  const AdminsPage({super.key});

  @override
  State<AdminsPage> createState() => _AdminsPageState();
}

class _AdminsPageState extends State<AdminsPage> {
  late Future<List<Admins>> admins;
  final searchCtrl = TextEditingController();
  String keyword = '';

  @override
  void initState() {
    super.initState();
    admins = ApiService.getAdmins();
    searchCtrl.addListener(() {
      setState(() {
        keyword = searchCtrl.text.trim().toLowerCase();
      });
    });
  }

  void refresh() {
    setState(() {
      admins = ApiService.getAdmins();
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
      appBar: AppBar(
        title: const Text('Admins'),
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AdminsForm()),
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
            child: FutureBuilder<List<Admins>>(
              future: admins,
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
                    .where((a) =>
                        keyword.isEmpty ||
                        a.fullName.toLowerCase().contains(keyword))
                    .toList();

                if (list.isEmpty) {
                  return const Center(
                    child: Text('Data admin masih kosong'),
                  );
                }

                return ListView.builder(
                  itemCount: list.length,
                  itemBuilder: (context, i) {
                    final admin = list[i];
                    final avatar = admin.fullName.isNotEmpty
                        ? admin.fullName[0].toUpperCase()
                        : 'A';

                    return DarkCardTile(
                      avatarText: avatar,
                      title: admin.fullName,
                      subtitle: admin.email,
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(
                              Icons.edit,
                              color: Colors.white70,
                            ),
                            onPressed: () async {
                              final result = await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => AdminsForm(admins: admin),
                                ),
                              );
                              if (result == true) refresh();
                            },
                          ),
                          IconButton(
                            icon: const Icon(
                              Icons.delete,
                              color: Colors.redAccent,
                            ),
                            onPressed: () async {
                              await ApiService.deleteAdmins(admin.id);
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
