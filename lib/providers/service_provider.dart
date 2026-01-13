import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../models/service.dart';
import '../config/constants.dart';

class ServiceProvider with ChangeNotifier {
  List<Service> _services = [];

  List<Service> get services => _services;

  Future<void> fetchServices() async {
    try {
      final url = Uri.parse('${ApiConfig.baseUrl}/services');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        _services = data.map((json) => Service.fromJson(json)).toList();
        notifyListeners();
      } else {
        throw Exception('Failed to load services');
      }
    } catch (e) {
      debugPrint('Error fetching services: $e');
    }
  }
}
