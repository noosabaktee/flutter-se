import 'package:flutter/material.dart';
import '../models/class_model.dart';
import '../models/level.dart';
import '../services/api_service.dart';
import '../widgets/dark_input.dart';

class ClassForm extends StatefulWidget {
  final ClassModel? classModel;
  const ClassForm({super.key, this.classModel});

  @override
  State<ClassForm> createState() => _ClassFormState();
}

class _ClassFormState extends State<ClassForm> {
  final nameCtrl = TextEditingController();

  List<Level> levels = [];
  int? selectedLevelId;
  bool loading = true;

  @override
  void initState() {
    super.initState();

    if (widget.classModel != null) {
      nameCtrl.text = widget.classModel!.nameClass;
      selectedLevelId = widget.classModel!.levelId;
    }

    loadLevels();
  }

  Future<void> loadLevels() async {
    final data = await ApiService.getLevels();
    setState(() {
      levels = data;
      if (selectedLevelId == null && levels.isNotEmpty) {
        selectedLevelId = levels.first.id;
      }
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.classModel == null ? 'Create Class' : 'Edit Class'),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  DarkInput(
                    label: 'Class Name',
                    hint: 'e.g. Kelas A',
                    icon: Icons.class_outlined,
                    controller: nameCtrl,
                  ),
                  const SizedBox(height: 16),

                  /// LEVEL DROPDOWN
                  DropdownButtonFormField<int>(
                    value: selectedLevelId,
                    decoration: const InputDecoration(
                      labelText: 'Level',
                      prefixIcon: Icon(Icons.stairs_outlined),
                    ),
                    items: levels.map((l) {
                      return DropdownMenuItem<int>(
                        value: l.id,
                        child: Text(l.nameLevel),
                      );
                    }).toList(),
                    onChanged: (v) {
                      setState(() => selectedLevelId = v);
                    },
                  ),

                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () async {
                        if (nameCtrl.text.isEmpty || selectedLevelId == null) {
                          return;
                        }

                        if (widget.classModel == null) {
                          await ApiService.createClass(
                            levelId: selectedLevelId!,
                            name: nameCtrl.text,
                          );
                        } else {
                          await ApiService.updateClass(
                            id: widget.classModel!.id,
                            levelId: selectedLevelId!,
                            name: nameCtrl.text,
                          );
                        }

                        Navigator.pop(context, true);
                      },
                      child: Text(
                        widget.classModel == null
                            ? 'Create Class →'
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
