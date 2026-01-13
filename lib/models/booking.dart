class Booking {
  final String id;
  final String userId;
  final String barbershopId;
  final String barberId;
  final String serviceId;
  final DateTime bookingTime;
  final String status;
  final String? aiHairstyleSuggestion;

  // 🔹 tên hiển thị
  final String? barberName;
  final String? serviceName;
  final String? barbershopName;
  final String? userName;

  Booking({
    required this.id,
    required this.userId,
    required this.barbershopId,
    required this.barberId,
    required this.serviceId,
    required this.bookingTime,
    required this.status,
    this.aiHairstyleSuggestion,
    this.userName,
    this.barberName,
    this.serviceName,
    this.barbershopName,
  });

  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      id: json['id'] ?? '',
      userId: json['userId'] ?? '',
      barbershopId: json['barbershopId'] ?? '',
      barberId: json['barberId'] ?? '',
      serviceId: json['serviceId'] ?? '',
      bookingTime: DateTime.parse(
        json['bookingTime'] ?? json['dateTime'],
      ),
      status: (json['status'] ?? 'pending').toString().toLowerCase(),
      aiHairstyleSuggestion: json['aiHairstyleSuggestion'],

      // 🔹 parse tên hiển thị
      userName: json['userName'],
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
      userName: userName,
      barberName: barberName,
      serviceName: serviceName,
      barbershopName: barbershopName,
    );
  }

  String get formattedDateTime =>
      '${bookingTime.day}/${bookingTime.month}/${bookingTime.year} '
          '${bookingTime.hour}:${bookingTime.minute.toString().padLeft(2, '0')}';
}
