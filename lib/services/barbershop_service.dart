import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/barbershop.dart';
import '../models/barber.dart';
import '../models/booking.dart';
import '../config/constants.dart'; // import ApiConfig

class BarbershopService {
  /// Fetch tất cả barbershops
  static Future<List<Barbershop>> fetchBarbershops() async {
    final url = Uri.parse('${ApiConfig.baseUrl}/barbershops');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((json) => Barbershop.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load barbershops: ${response.statusCode}');
    }
  }

  /// Fetch tất cả barbers
  static Future<List<Barber>> fetchBarbers() async {
    final url = Uri.parse('${ApiConfig.baseUrl}/barbers');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((json) => Barber.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load barbers: ${response.statusCode}');
    }
  }

  /// Fetch barbers by shopId
  static Future<List<Barber>> fetchBarbersByShop(String shopId) async {
    final url = Uri.parse('${ApiConfig.baseUrl}/barbers/by-shop/$shopId');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => Barber.fromJson(e)).toList();
    } else {
      return [];
    }
  }

  /// 🔥 Lấy tất cả booking của barber
  static Future<List<Booking>> fetchBookingsByBarber(String barberId) async {
    final url = Uri.parse('${ApiConfig.baseUrl}/bookings/by-barber/$barberId');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((json) => Booking.fromJson(json)).toList();
    } else {
      return [];
    }
  }

  /// 🔥 Cập nhật trạng thái booking
  static Future<bool> updateBookingStatus(String bookingId, String newStatus) async {
    final url = Uri.parse('${ApiConfig.baseUrl}/bookings/$bookingId');

    final response = await http.put(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({"status": newStatus}),
    );

    return response.statusCode == 200;
  }
}
