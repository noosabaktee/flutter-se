class Waktu {
  final int id;
  final String nameTime;
  final String? timesIn;
  final String? timesOut;

  Waktu({
    required this.id,
    required this.nameTime,
    this.timesIn,
    this.timesOut,
  });

  factory Waktu.fromJson(Map<String, dynamic> json) {
    return Waktu(
      id: json['id'],
      nameTime: json['name_time'],
      timesIn: json['times_in'],
      timesOut: json['times_out'],
    );
  }
}
