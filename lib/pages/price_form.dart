import 'package:flutter/material.dart';

import '../models/price.dart';
import '../models/level.dart';
import '../models/class_model.dart';
import '../services/api_service.dart';
import '../widgets/dark_input.dart';

class PriceForm extends StatefulWidget {
  final Price? price;
  const PriceForm({super.key, this.price});

  @override
  State<PriceForm> createState() => _PriceFormState();
}

class _PriceFormState extends State<PriceForm> {
  int? selectedLevelId;
  int? selectedClassId;

  final priceCtrl = TextEditingController();

  late Future<List<Level>> levelsFuture;
  late Future<List<ClassModel>> classesFuture;

  List<ClassModel> allClasses = [];
  List<ClassModel> filteredClasses = [];

  @override
  void initState() {
    super.initState();

    levelsFuture = ApiService.getLevels();
    classesFuture = ApiService.getClasses();

    // ===== EDIT MODE =====
    if (widget.price != null) {
      selectedLevelId = widget.price!.levelId;
      selectedClassId = widget.price!.classId;
      priceCtrl.text = widget.price!.price.toString();
    }

    // ===== LOAD CLASSES =====
    classesFuture.then((value) {
      allClasses = value;

      if (selectedLevelId != null) {
        filteredClasses =
            allClasses.where((c) => c.levelId == selectedLevelId).toList();
      }

      setState(() {});
    });
  }

  /// ===== HELPER: CEK VALUE ADA DI ITEMS =====
  bool classExists(int? classId) {
    if (classId == null) return false;
    return filteredClasses.any((c) => c.id == classId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.price == null ? 'Create Price' : 'Edit Price'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// ===== LEVEL DROPDOWN =====
            FutureBuilder<List<Level>>(
              future: levelsFuture,
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: CircularProgressIndicator(),
                    ),
                  );
                }

                return DropdownButtonFormField<int>(
                  value: selectedLevelId,
                  decoration: const InputDecoration(
                    labelText: 'Level',
                    prefixIcon: Icon(Icons.school, color: Colors.white70),
                  ),
                  dropdownColor: const Color(0xFF121B2D),
                  hint: const Text('Pilih Level'),
                  items: snapshot.data!
                      .map(
                        (level) => DropdownMenuItem<int>(
                          value: level.id,
                          child: Text(level.nameLevel),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedLevelId = value;

                      // 🔴 WAJIB RESET CLASS
                      selectedClassId = null;

                      filteredClasses = allClasses
                          .where((c) => c.levelId == value)
                          .toList();
                    });
                  },
                );
              },
            ),

            const SizedBox(height: 14),

            /// ===== CLASS DROPDOWN (AMAN) =====
            DropdownButtonFormField<int>(
              value: classExists(selectedClassId)
                  ? selectedClassId
                  : null,
              decoration: const InputDecoration(
                labelText: 'Class',
                prefixIcon: Icon(Icons.class_, color: Colors.white70),
              ),
              dropdownColor: const Color(0xFF121B2D),
              hint: const Text('Pilih Class'),
              items: filteredClasses
                  .map(
                    (c) => DropdownMenuItem<int>(
                      value: c.id,
                      child: Text(
                        '${c.nameClass}',
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedClassId = value;
                });
              },
            ),

            const SizedBox(height: 14),

            /// ===== PRICE =====
            DarkInput(
              label: 'Price',
              hint: 'e.g. 300000',
              icon: Icons.attach_money,
              controller: priceCtrl,
              keyboardType: TextInputType.number,
            ),

            const SizedBox(height: 22),

            /// ===== SAVE =====
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  final int priceValue =
                      int.parse(priceCtrl.text);

                  if (widget.price == null) {
                    await ApiService.createPrice(
                      levelId: selectedLevelId!,
                      classId: selectedClassId!,
                      price: priceValue,
                    );
                  } else {
                    await ApiService.updatePrice(
                      id: widget.price!.id,
                      levelId: selectedLevelId!,
                      classId: selectedClassId!,
                      price: priceValue,
                    );
                  }

                  Navigator.pop(context, true);
                },
                child: Text(
                  widget.price == null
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
