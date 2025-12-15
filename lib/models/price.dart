class Price {
  final int id;
  final int levelId;
  final int classId;
  final int price;

  Price({
    required this.id,
    required this.levelId,
    required this.classId,
    required this.price,
  });

  factory Price.fromJson(Map<String, dynamic> json) {
    return Price(
      id: int.parse(json['id'].toString()),
      levelId: int.parse(json['level_id'].toString()),
      classId: int.parse(json['class_id'].toString()),
      price: double.parse(json['price'].toString()).toInt(),
    );
  }
}
