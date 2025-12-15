import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/curriculum.dart';
import '../models/price.dart';
import '../models/class_model.dart';
import '../models/level.dart';
import '../models/waktu.dart';
import '../models/program.dart';
import '../models/admins.dart';
import '../models/students.dart';

class ApiService {
  static const String baseUrl = 'https://sinareducation.my.id/api';

  // ======================
  // ADMINS (JANGAN DIUBAH)
  // ======================
  static Future<List<Admins>> getAdmins() async {
    final res = await http.get(Uri.parse('$baseUrl/admins'));

    final body = jsonDecode(res.body);
    final List data = body['data'];

    return data.map((e) => Admins.fromJson(e)).toList();
  }

  static Future<void> createAdmins({
    required String fullName,
    required String email,
    required String address,
  }) async {
    await http.post(
      Uri.parse('$baseUrl/admins'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'full_name': fullName,
        'email': email,
        'address': address,
      }),
    );
  }

  static Future<void> updateAdmins({
    required int id,
    required String fullName,
    required String email,
    required String address,
  }) async {
    await http.put(
      Uri.parse('$baseUrl/admins/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'full_name': fullName,
        'email': email,
        'address': address,
      }),
    );
  }

  static Future<void> deleteAdmins(int id) async {
    await http.delete(Uri.parse('$baseUrl/admins/$id'));
  }

  // ======================
  // STUDENTS (TAMBAHAN)
  // ======================

  static Future<List<Student>> getStudents() async {
    final res = await http.get(Uri.parse('$baseUrl/students'));

    final body = jsonDecode(res.body);

    // support pagination & non-pagination
    final List data =
        body['data'] is List ? body['data'] : body['data']['data'];

    return data.map((e) => Student.fromJson(e)).toList();
  }

  static Future<void> createStudent({
    required String fullName,
    required String email,
    required String status,
  }) async {
    await http.post(
      Uri.parse('$baseUrl/students'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'full_name': fullName,
        'student_email': email,
        'status': status,
      }),
    );
  }

  static Future<void> updateStudent({
    required int id,
    required String fullName,
    required String email,
    required String status,
  }) async {
    await http.put(
      Uri.parse('$baseUrl/students/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'full_name': fullName,
        'student_email': email,
        'status': status,
      }),
    );
  }

  static Future<void> deleteStudent(int id) async {
    await http.delete(Uri.parse('$baseUrl/students/$id'));
  }

  static Future<bool> createCurriculum(String name) async {
    final res = await http.post(
      Uri.parse('$baseUrl/curriculums'),
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
      body: json.encode({'name_curriculum': name}),
    );

    return res.statusCode == 201;
  }

  static Future<bool> updateCurriculum({
    required int id,
    required String name,
  }) async {
    final res = await http.put(
      Uri.parse('$baseUrl/curriculums/$id'),
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
      body: json.encode({'name_curriculum': name}),
    );

    return res.statusCode == 200;
  }

  static Future<bool> deleteCurriculum(int id) async {
    final res = await http.delete(
      Uri.parse('$baseUrl/curriculums/$id'),
      headers: {'Accept': 'application/json'},
    );

    return res.statusCode == 200;
  }

  /// ================= PRICE =================

  static Future<List<Price>> getPrices() async {
    final res = await http.get(
      Uri.parse('$baseUrl/prices'),
      headers: {'Accept': 'application/json'},
    );

    final body = json.decode(res.body);

    return List<Price>.from(
      body['data'].map((x) => Price.fromJson(x)),
    );
  }

  static Future<bool> createPrice({
    required int levelId,
    required int classId,
    required int price,
  }) async {
    final res = await http.post(
      Uri.parse('$baseUrl/prices'),
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
      body: json.encode({
        'level_id': levelId,
        'class_id': classId,
        'price': price,
      }),
    );

    return res.statusCode == 201;
  }

  // ================= LEVEL =================
  static Future<List<Level>> getLevels() async {
    final res = await http.get(
      Uri.parse('$baseUrl/levels'),
      headers: {'Accept': 'application/json'},
    );

    final body = json.decode(res.body);

    return List<Level>.from(
      body['data'].map((x) => Level.fromJson(x)),
    );
  }

  static Future<bool> createLevel(String name) async {
    final res = await http.post(
      Uri.parse('$baseUrl/levels'),
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
      body: json.encode({'name_level': name}),
    );

    return res.statusCode == 201;
  }

  static Future<bool> updateLevel({
    required int id,
    required String name,
  }) async {
    final res = await http.put(
      Uri.parse('$baseUrl/levels/$id'),
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
      body: json.encode({'name_level': name}),
    );

    return res.statusCode == 200;
  }

  static Future<bool> deleteLevel(int id) async {
    final res = await http.delete(
      Uri.parse('$baseUrl/levels/$id'),
      headers: {'Accept': 'application/json'},
    );

    return res.statusCode == 200;
  }

  // ================= CLASS =================
  static Future<List<ClassModel>> getClasses() async {
    final res = await http.get(
      Uri.parse('$baseUrl/classes'),
      headers: {'Accept': 'application/json'},
    );

    final body = json.decode(res.body);

    return List<ClassModel>.from(
      body['data'].map((x) => ClassModel.fromJson(x)),
    );
  }

  static Future<bool> createClass({
    required int levelId,
    required String name,
  }) async {
    final res = await http.post(
      Uri.parse('$baseUrl/classes'),
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
      body: json.encode({
        'level_id': levelId,
        'name_class': name,
      }),
    );

    return res.statusCode == 201;
  }

  static Future<bool> updateClass({
    required int id,
    required int levelId,
    required String name,
  }) async {
    final res = await http.put(
      Uri.parse('$baseUrl/classes/$id'),
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
      body: json.encode({
        'level_id': levelId,
        'name_class': name,
      }),
    );

    return res.statusCode == 200;
  }

  static Future<bool> deleteClass(int id) async {
    final res = await http.delete(
      Uri.parse('$baseUrl/classes/$id'),
      headers: {'Accept': 'application/json'},
    );

    return res.statusCode == 200;
  }

  // ================= UPDATE PRICE =================
  static Future<bool> updatePrice({
    required int id,
    required int levelId,
    required int classId,
    required int price,
  }) async {
    final res = await http.put(
      Uri.parse('$baseUrl/prices/$id'),
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
      body: json.encode({
        'level_id': levelId,
        'class_id': classId,
        'price': price,
      }),
    );

    return res.statusCode == 200;
  }

  // ================= DELETE PRICE =================
  static Future<bool> deletePrice(int id) async {
    final res = await http.delete(
      Uri.parse('$baseUrl/prices/$id'),
      headers: {'Accept': 'application/json'},
    );

    return res.statusCode == 200;
  }

  // ================= WAKTU =================
  static Future<List<Waktu>> getTimes() async {
    final res = await http.get(Uri.parse('$baseUrl/times'));
    final data = jsonDecode(res.body)['data'] as List;
    return data.map((e) => Waktu.fromJson(e)).toList();
  }

  static Future<void> createTime(String name) async {
    await http.post(
      Uri.parse('$baseUrl/times'),
      body: {'name_time': name},
    );
  }

  static Future<void> updateTime(
      {required int id, required String name}) async {
    await http.put(
      Uri.parse('$baseUrl/times/$id'),
      body: {'name_time': name},
    );
  }

  static Future<void> deleteTime(int id) async {
    await http.delete(Uri.parse('$baseUrl/times/$id'));
  }

// ================= PROGRAM =================
  static Future<List<Program>> getPrograms() async {
    final res = await http.get(Uri.parse('$baseUrl/programs'));
    final data = jsonDecode(res.body)['data'] as List;
    return data.map((e) => Program.fromJson(e)).toList();
  }

  static Future<void> createProgram(String name) async {
    await http.post(
      Uri.parse('$baseUrl/programs'),
      body: {'name_program': name},
    );
  }

  static Future<void> updateProgram(
      {required int id, required String name}) async {
    await http.put(
      Uri.parse('$baseUrl/programs/$id'),
      body: {'name_program': name},
    );
  }

  static Future<void> deleteProgram(int id) async {
    await http.delete(Uri.parse('$baseUrl/programs/$id'));
  }
}
