class Barbershop {
  final String id;
  final String name;
  final String address;
  final String imageUrl;
  final double rating;
  final List<String> barberIds;

  Barbershop({
    required this.id,
    required this.name,
    required this.address,
    required this.imageUrl,
    required this.rating,
    required this.barberIds,
  });

  factory Barbershop.fromJson(Map<String, dynamic> json) {
    return Barbershop(
      id: json['id'],
      name: json['name'],
      address: json['address'],
      imageUrl: json['imageUrl'] ?? '',
      rating: (json['rating'] ?? 0).toDouble(),
      barberIds: List<String>.from(json['barberIds'] ?? []),
    );
  }
}
