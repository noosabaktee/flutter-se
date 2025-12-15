import 'package:flutter/material.dart';
import '../models/waktu.dart';
import '../services/api_service.dart';
import '../widgets/dark_input.dart';

class WaktuForm extends StatefulWidget {
  final Waktu? waktu;
  const WaktuForm({super.key, this.waktu});

  @override
  State<WaktuForm> createState() => _WaktuFormState();
}

class _WaktuFormState extends State<WaktuForm> {
  final nameCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.waktu != null) {
      nameCtrl.text = widget.waktu!.nameTime;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.waktu == null ? 'Create Waktu' : 'Edit Waktu'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DarkInput(
              label: 'Nama Waktu',
              hint: 'Pagi (08:00 - 10:00)',
              icon: Icons.access_time,
              controller: nameCtrl,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                if (widget.waktu == null) {
                  await ApiService.createTime(nameCtrl.text);
                } else {
                  await ApiService.updateTime(
                    id: widget.waktu!.id,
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
