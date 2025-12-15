import 'package:flutter/material.dart';
import '../models/curriculum.dart';
import '../services/api_service.dart';
import '../widgets/dark_input.dart';

class CurriculumForm extends StatefulWidget {
  final Curriculum? curriculum;
  const CurriculumForm({super.key, this.curriculum});

  @override
  State<CurriculumForm> createState() => _CurriculumFormState();
}

class _CurriculumFormState extends State<CurriculumForm> {
  final nameCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.curriculum != null) {
      nameCtrl.text = widget.curriculum!.nameCurriculum;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.curriculum == null ? 'Create Curriculum' : 'Edit Curriculum'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DarkInput(
              label: 'Curriculum Name',
              hint: 'e.g. Kurikulum Merdeka',
              icon: Icons.book_outlined,
              controller: nameCtrl,
            ),
            const SizedBox(height: 22),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  final name = nameCtrl.text;

                  if (widget.curriculum == null) {
                    await ApiService.createCurriculum(name);
                  } else {
                    await ApiService.updateCurriculum(
                      id: widget.curriculum!.id,
                      name: name,
                    );
                  }

                  Navigator.pop(context, true);
                },
                child: Text(widget.curriculum == null ? 'Create Account →' : 'Update →'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
