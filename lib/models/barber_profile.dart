class BarberProfile {
  final String id;
  final String name;
  final String imageUrl;
  final double? rating;
  final String? barbershopId;
  final String? barbershopName;
  final List<String> specialties;

  BarberProfile({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.rating,
    this.barbershopId,
    this.barbershopName,
    required this.specialties,
  });

  factory BarberProfile.fromJson(Map<String, dynamic> json) {
    return BarberProfile(
      id: json['id'],
      name: json['name'],
      imageUrl: json['imageUrl'] ?? '',
      rating: (json['rating'] ?? 0).toDouble(),
      barbershopId: json['barbershopId'],
      barbershopName: json['barbershopName'],
      specialties: List<String>.from(json['specialties'] ?? []),
    );
  }
}
