import 'package:flutter/material.dart';
import '../models/admins.dart';
import '../services/api_service.dart';
import '../widgets/dark_input.dart';

class AdminsForm extends StatefulWidget {
  final Admins? admins;
  const AdminsForm({super.key, this.admins});

  @override
  State<AdminsForm> createState() => _AdminsFormState();
}

class _AdminsFormState extends State<AdminsForm> {
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final addressCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.admins != null) {
      nameCtrl.text = widget.admins!.fullName;
      emailCtrl.text = widget.admins!.email;
      addressCtrl.text = widget.admins!.address;
    }
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    emailCtrl.dispose();
    addressCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.admins == null ? 'Create Admin' : 'Edit Admin',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DarkInput(
              label: 'Full Name',
              hint: 'e.g. John Doe',
              icon: Icons.person_outline,
              controller: nameCtrl,
            ),
            const SizedBox(height: 16),
            DarkInput(
              label: 'Email',
              hint: 'e.g. admin@mail.com',
              icon: Icons.email_outlined,
              controller: emailCtrl,
            ),
            const SizedBox(height: 16),
            DarkInput(
              label: 'Address',
              hint: 'e.g. Jakarta',
              icon: Icons.location_on_outlined,
              controller: addressCtrl,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  if (nameCtrl.text.isEmpty ||
                      emailCtrl.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Nama dan email wajib diisi'),
                      ),
                    );
                    return;
                  }

                  if (widget.admins == null) {
                    await ApiService.createAdmins(
                      fullName: nameCtrl.text,
                      email: emailCtrl.text,
                      address: addressCtrl.text,
                    );
                  } else {
                    await ApiService.updateAdmins(
                      id: widget.admins!.id,
                      fullName: nameCtrl.text,
                      email: emailCtrl.text,
                      address: addressCtrl.text,
                    );
                  }

                  Navigator.pop(context, true);
                },
                child: Text(
                  widget.admins == null
                      ? 'Create Account →'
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
