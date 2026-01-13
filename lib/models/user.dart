class User {
  final String id;
  final String email;
  final String name;
  final String role;        // User | Barber | Barbershop
  final String? barberId;   // chỉ có nếu role == Barber

  User({
    required this.id,
    required this.email,
    required this.name,
    required this.role,
    this.barberId,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      email: json['email'],
      name: json['name'],
      role: json['role'],
      barberId: json['barberId'],
    );
  }
}
