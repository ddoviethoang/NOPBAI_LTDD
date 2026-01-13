class Barber {
  final String id;
  final String name;
  final String imageUrl;
  final double rating;
  final List<String> specialties;
  final String barbershopId;

  Barber({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.rating,
    required this.specialties,
    required this.barbershopId,
  });
  factory Barber.fromJson(Map<String, dynamic> json) {
    return Barber(
      id: json['id'],
      name: json['name'],
      imageUrl: json['imageUrl'] ?? '',
      rating: (json['rating'] ?? 0).toDouble(),
      specialties: List<String>.from(json['specialties'] ?? []),
      barbershopId: json['barbershopId'],
    );
  }

}

