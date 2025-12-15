class Level {
  final int id;
  final String nameLevel;

  Level({
    required this.id,
    required this.nameLevel,
  });

  factory Level.fromJson(Map<String, dynamic> json) {
    return Level(
      id: int.parse(json['id'].toString()),
      nameLevel: json['name_level'],
    );
  }
}
