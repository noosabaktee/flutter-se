class Program {
  final int id;
  final String namaProgram;

  Program({
    required this.id,
    required this.namaProgram,
  });

  factory Program.fromJson(Map<String, dynamic> json) {
    return Program(
      id: json['id'],
      namaProgram: json['name_program'],
    );
  }
}
