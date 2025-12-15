class Student {
  final int id;
  final String fullName;
  final String email;
  final String status;

  Student({
    required this.id,
    required this.fullName,
    required this.email,
    required this.status,
  });

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id'],
      fullName: json['full_name'],
      email: json['student_email'],
      status: json['status'],
    );
  }
}
