class Admins {
  final int id;
  final String fullName;
  final String email;
  final String address;

  Admins({
    required this.id,
    required this.fullName,
    required this.email,
    required this.address,
  });

  factory Admins.fromJson(Map<String, dynamic> json) {
    return Admins(
      id: json['id'],
      fullName: json['full_name'],
      email: json['email'],
      address: json['address'] ?? '',
    );
  }
}
