import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/booking.dart';
import '../config/constants.dart';

class BookingProvider with ChangeNotifier {
  // ================= DATA =================
  List<Booking> _bookings = [];

  DateTime? _selectedDateTime;
  String? _aiHairstyleSuggestion;

  // ================= GETTERS =================
  List<Booking> get bookings => _bookings;
  DateTime? get selectedDateTime => _selectedDateTime;
  String? get aiHairstyleSuggestion => _aiHairstyleSuggestion;

  // ================= TEMP STATE (UI FLOW) =================
  void setSelectedDateTime(DateTime dateTime) {
    _selectedDateTime = dateTime;
    notifyListeners();
  }

  void setAiHairstyleSuggestion(String suggestion) {
    _aiHairstyleSuggestion = suggestion;
    notifyListeners();
  }

  void clearSelection() {
    _selectedDateTime = null;
    _aiHairstyleSuggestion = null;
    notifyListeners();
  }

  // ================= FETCH BOOKINGS =================
  Future<void> fetchBookings() async {
    final url = Uri.parse('${ApiConfig.baseUrl}/bookings');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      _bookings = data.map((e) => Booking.fromJson(e)).toList();
      notifyListeners();
    } else {
      throw Exception('Failed to load bookings: ${response.body}');
    }
  }

  Future<void> fetchBookingsByUser(String userId) async {
    final url = Uri.parse('${ApiConfig.baseUrl}/bookings/by-user/$userId');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      _bookings = data.map((e) => Booking.fromJson(e)).toList();
      notifyListeners();
    } else {
      throw Exception('Failed to load bookings by user: ${response.body}');
    }
  }

  Future<void> fetchBookingsByBarber(String barberId) async {
    final url = Uri.parse('${ApiConfig.baseUrl}/bookings/by-barber/$barberId');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      _bookings = data.map((e) => Booking.fromJson(e)).toList();
      notifyListeners();
    } else {
      throw Exception('Failed to load bookings by barber: ${response.body}');
    }
  }

  // ================= CREATE BOOKING =================
  Future<String> createBooking({
    required String userId,
    required String barbershopId,
    required String barberId,
    required String serviceId,
    required DateTime dateTime,
    String? aiSuggestion,
  }) async {
    final url = Uri.parse('${ApiConfig.baseUrl}/bookings');

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "userId": userId,
        "barbershopId": barbershopId,
        "barberId": barberId,
        "serviceId": serviceId,
        "bookingTime": dateTime.toIso8601String(),
        "status": "pending",
        "aiHairstyleSuggestion": aiSuggestion,
      }),
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final booking = Booking.fromJson(data);
      _bookings.add(booking);
      notifyListeners();
      return booking.id;
    } else {
      throw Exception('Failed to create booking: ${response.body}');
    }
  }

  // ================= CONFIRM BOOKING =================
  Future<void> confirmBooking({
    required String bookingId,
    required String actorId,
    required String role, // "User" hoặc "Barber"
  }) async {
    final url = Uri.parse('${ApiConfig.baseUrl}/bookings/$bookingId/confirm?actorId=$actorId&role=$role');

    final response = await http.put(url);

    if (response.statusCode == 200) {
      final index = _bookings.indexWhere((b) => b.id == bookingId);
      if (index != -1) {
        _bookings[index] = _bookings[index].copyWith(status: 'confirmed');
        notifyListeners();
      }
    } else {
      throw Exception('Failed to confirm booking: ${response.body}');
    }
  }

  // ================= CANCEL BOOKING =================
  Future<void> cancelBooking({
    required String bookingId,
    required String actorId,
    required String role,
  }) async {
    final url = Uri.parse('${ApiConfig.baseUrl}/bookings/$bookingId/cancel?actorId=$actorId&role=$role');

    final response = await http.put(url);

    if (response.statusCode == 200) {
      final index = _bookings.indexWhere((b) => b.id == bookingId);
      if (index != -1) {
        _bookings[index] = _bookings[index].copyWith(status: 'cancelled');
        notifyListeners();
      }
    } else {
      throw Exception('Failed to cancel booking: ${response.body}');
    }
  }
  Future<void> deleteBooking(String bookingId) async {
    final url = Uri.parse('${ApiConfig.baseUrl}/bookings/$bookingId');

    final response = await http.delete(url);

    if (response.statusCode == 204) {
      _bookings.removeWhere((b) => b.id == bookingId);
      notifyListeners();
    } else {
      throw Exception('Failed to delete booking');
    }
  }

  // ================= FILTER =================
  List<Booking> getPendingBookings() {
    return _bookings.where((b) => b.status == 'pending').toList();
  }
}
