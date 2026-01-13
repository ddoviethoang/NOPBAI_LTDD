import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import '../config/constants.dart';

class AuthProvider with ChangeNotifier {
  User? _currentUser;
  bool _isLoading = false;

  User? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _currentUser != null;

  final String baseUrl = '${ApiConfig.baseUrl}/auth';

  // ================= LOGIN =================
  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    try {
      final uri = Uri.parse('$baseUrl/login');
      if (kDebugMode) print('Login POST URL: $uri');

      final response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'password': password}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        _currentUser = User.fromJson(data);

        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('user', jsonEncode(data));

        _isLoading = false;
        notifyListeners();
        return true;
      }
    } catch (e) {
      if (kDebugMode) print('Login error: $e');
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }

  // ================= REGISTER =================
  Future<bool> register(
      String email,
      String password,
      String name, {
        bool isBarbershop = false,
      }) async {
    _isLoading = true;
    notifyListeners();

    try {
      final uri = Uri.parse('$baseUrl/register');
      if (kDebugMode) print('Register POST URL: $uri');

      final response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password': password,
          'name': name,
          'isBarbershop': isBarbershop,
        }),
      );

      if (response.statusCode == 200) {
        // Sau khi register thành công, tự động login
        return await login(email, password);
      }
    } catch (e) {
      if (kDebugMode) print('Register error: $e');
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }

  // ================= LOGOUT =================
  Future<void> logout() async {
    _currentUser = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('user');
    notifyListeners();
  }

  // ================= LOAD SESSION =================
  Future<void> loadUserFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.containsKey('user')) {
      final data = jsonDecode(prefs.getString('user')!);
      _currentUser = User.fromJson(data);
      notifyListeners();
    }
  }
}
