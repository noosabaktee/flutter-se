import 'package:flutter/material.dart';
import '../models/program.dart';
import '../services/api_service.dart';
import '../widgets/dark_card_tile.dart';
import 'program_form.dart';

class ProgramPage extends StatefulWidget {
  const ProgramPage({super.key});

  @override
  State<ProgramPage> createState() => _ProgramPageState();
}

class _ProgramPageState extends State<ProgramPage> {
  late Future<List<Program>> programs;

  @override
  void initState() {
    super.initState();
    programs = ApiService.getPrograms();
  }

  void refresh() {
    setState(() {
      programs = ApiService.getPrograms();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Program')),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ProgramForm()),
          );
          if (result == true) refresh();
        },
      ),
      body: FutureBuilder<List<Program>>(
        future: programs,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = snapshot.data!;
          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, i) {
              final p = data[i];
              return DarkCardTile(
                avatarText: p.namaProgram[0],
                title: p.namaProgram,
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () async {
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ProgramForm(program: p),
                          ),
                        );
                        if (result == true) refresh();
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () async {
                        await ApiService.deleteProgram(p.id);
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
