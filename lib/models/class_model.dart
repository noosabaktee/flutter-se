class ClassModel {
  final int id;
  final int levelId;
  final String nameClass;

  ClassModel({
    required this.id,
    required this.levelId,
    required this.nameClass,
  });

  factory ClassModel.fromJson(Map<String, dynamic> json) {
    return ClassModel(
      id: int.parse(json['id'].toString()),
      levelId: int.parse(json['level_id'].toString()),
      nameClass: json['name_class'],
    );
  }
}
