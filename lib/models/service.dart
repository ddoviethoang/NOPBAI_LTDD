class Service {
  final String id;
  final String name;
  final String? description;
  final double price;
  final int durationMinutes;

  Service({
    required this.id,
    required this.name,
    this.description,
    required this.price,
    required this.durationMinutes,
  });

  factory Service.fromJson(Map<String, dynamic> json) => Service(
    id: json['id'],
    name: json['name'],
    description: json['description'],
    price: (json['price'] as num).toDouble(),
    durationMinutes: json['durationMinutes'],
  );
}
