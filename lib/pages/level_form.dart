import 'package:flutter/material.dart';
import '../models/level.dart';
import '../services/api_service.dart';
import '../widgets/dark_input.dart';

class LevelForm extends StatefulWidget {
  final Level? level;
  const LevelForm({super.key, this.level});

  @override
  State<LevelForm> createState() => _LevelFormState();
}

class _LevelFormState extends State<LevelForm> {
  final nameCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.level != null) {
      nameCtrl.text = widget.level!.nameLevel;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.level == null ? 'Create Level' : 'Edit Level'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DarkInput(
              label: 'Level Name',
              hint: 'e.g. Beginner',
              icon: Icons.stairs_outlined,
              controller: nameCtrl,
            ),
            const SizedBox(height: 22),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  final name = nameCtrl.text;

                  if (widget.level == null) {
                    await ApiService.createLevel(name);
                  } else {
                    await ApiService.updateLevel(
                      id: widget.level!.id,
                      name: name,
                    );
                  }

                  Navigator.pop(context, true);
                },
                child: Text(
                  widget.level == null ? 'Create Level →' : 'Update →',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
