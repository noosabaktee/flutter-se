import 'package:flutter/material.dart';
import '../models/students.dart';
import '../services/api_service.dart';
import '../widgets/dark_input.dart';

class StudentsForm extends StatefulWidget {
  final Student? student;
  const StudentsForm({super.key, this.student});

  @override
  State<StudentsForm> createState() => _StudentsFormState();
}

class _StudentsFormState extends State<StudentsForm> {
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final statusCtrl = TextEditingController(text: 'active');

  @override
  void initState() {
    super.initState();
    if (widget.student != null) {
      nameCtrl.text = widget.student!.fullName;
      emailCtrl.text = widget.student!.email;
      statusCtrl.text = widget.student!.status;
    }
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    emailCtrl.dispose();
    statusCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.student == null ? 'Create Student' : 'Edit Student',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DarkInput(
              label: 'Full Name',
              hint: 'e.g. Budi Santoso',
              icon: Icons.person_outline,
              controller: nameCtrl,
            ),
            const SizedBox(height: 16),
            DarkInput(
              label: 'Email',
              hint: 'e.g. siswa@mail.com',
              icon: Icons.email_outlined,
              controller: emailCtrl,
            ),
            const SizedBox(height: 16),
            DarkInput(
              label: 'Status',
              hint: 'active / inactive',
              icon: Icons.info_outline,
              controller: statusCtrl,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  if (nameCtrl.text.isEmpty || emailCtrl.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Nama dan email wajib diisi'),
                      ),
                    );
                    return;
                  }

                  if (widget.student == null) {
                    await ApiService.createStudent(
                      fullName: nameCtrl.text,
                      email: emailCtrl.text,
                      status: statusCtrl.text,
                    );
                  } else {
                    await ApiService.updateStudent(
                      id: widget.student!.id,
                      fullName: nameCtrl.text,
                      email: emailCtrl.text,
                      status: statusCtrl.text,
                    );
                  }

                  Navigator.pop(context, true);
                },
                child: Text(
                  widget.student == null
                      ? 'Create Student →'
                      : 'Update →',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
