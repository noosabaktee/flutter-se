import 'package:flutter/material.dart';
import '../models/program.dart';
import '../services/api_service.dart';
import '../widgets/dark_input.dart';

class ProgramForm extends StatefulWidget {
  final Program? program;
  const ProgramForm({super.key, this.program});

  @override
  State<ProgramForm> createState() => _ProgramFormState();
}

class _ProgramFormState extends State<ProgramForm> {
  final nameCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.program != null) {
      nameCtrl.text = widget.program!.namaProgram;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.program == null ? 'Create Program' : 'Edit Program'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DarkInput(
              label: 'Nama Program',
              hint: 'Bimbel / Private / Try Out',
              icon: Icons.school,
              controller: nameCtrl,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                if (widget.program == null) {
                  await ApiService.createProgram(nameCtrl.text);
                } else {
                  await ApiService.updateProgram(
                    id: widget.program!.id,
                    name: nameCtrl.text,
                  );
                }
                Navigator.pop(context, true);
              },
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }
}
