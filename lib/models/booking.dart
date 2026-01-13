class Booking {
  final String id;
  final String userId;
  final String barbershopId;
  final String barberId;
  final String serviceId;
  final DateTime bookingTime;
  final String status;
  final String? aiHairstyleSuggestion;

  // 🔹 mới: hiển thị tên
  final String? barberName;
  final String? serviceName;
  final String? barbershopName;

  Booking({
    required this.id,
    required this.userId,
    required this.barbershopId,
    required this.barberId,
    required this.serviceId,
    required this.bookingTime,
    required this.status,
    this.aiHairstyleSuggestion,
    this.barberName,
    this.serviceName,
    this.barbershopName,
  });

  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      id: json['id'],
      userId: json['userId'],
      barbershopId: json['barbershopId'],
      barberId: json['barberId'],
      serviceId: json['serviceId'],
      bookingTime: DateTime.parse(json['bookingTime'] ?? json['dateTime']),
      status: (json['status'] as String).toLowerCase(),
      aiHairstyleSuggestion: json['aiHairstyleSuggestion'],

      // 🔹 parse tên hiển thị từ backend (nếu có)
      barberName: json['barberName'],
      serviceName: json['serviceName'],
      barbershopName: json['barbershopName'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "userId": userId,
      "barbershopId": barbershopId,
      "barberId": barberId,
      "serviceId": serviceId,
      "bookingTime": bookingTime.toIso8601String(),
      "status": status,
      "aiHairstyleSuggestion": aiHairstyleSuggestion,
    };
  }

  Booking copyWith({String? status}) {
    return Booking(
      id: id,
      userId: userId,
      barbershopId: barbershopId,
      barberId: barberId,
      serviceId: serviceId,
      bookingTime: bookingTime,
      status: status ?? this.status,
      aiHairstyleSuggestion: aiHairstyleSuggestion,
      barberName: barberName,
      serviceName: serviceName,
      barbershopName: barbershopName,
    );
  }

  String get formattedDateTime =>
      '${bookingTime.day}/${bookingTime.month}/${bookingTime.year} '
          '${bookingTime.hour}:${bookingTime.minute.toString().padLeft(2, '0')}';
}
