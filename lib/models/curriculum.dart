class Curriculum {
  final int id;
  final String nameCurriculum;

  Curriculum({
    required this.id,
    required this.nameCurriculum,
  });

  factory Curriculum.fromJson(Map<String, dynamic> json) {
    return Curriculum(
      id: json['id'],
      nameCurriculum: json['name_curriculum'],
    );
  }
}
