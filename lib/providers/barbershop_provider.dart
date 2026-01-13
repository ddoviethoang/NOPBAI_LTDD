import 'dart:convert';
import 'package:flutter/foundation.dart';
import '../models/barbershop.dart';
import '../models/barber.dart';
import '../models/service.dart';
import '../models/barber_profile.dart';
import '../services/barbershop_service.dart';
import '../config/constants.dart';
import 'package:http/http.dart' as http;

class BarbershopProvider with ChangeNotifier {
  List<Barbershop> _barbershops = [];
  List<Barber> _barbers = [];
  List<Service> _services = [];

  Barbershop? _selectedBarbershop;
  Barber? _selectedBarber;
  Service? _selectedService;

  bool _isLoadingBarbers = false;

  BarbershopProvider() {
    fetchBarbershops();
  }

  // ===== GETTER =====
  List<Barbershop> get barbershops => _barbershops;
  List<Barber> get barbers => _barbers;
  List<Service> get services => _services;

  Barbershop? get selectedBarbershop => _selectedBarbershop;
  Barber? get selectedBarber => _selectedBarber;
  Service? get selectedService => _selectedService;

  bool get isLoadingBarbers => _isLoadingBarbers;

  // ===== SELECT =====
  Future<void> selectBarbershop(Barbershop barbershop) async {
    _selectedBarbershop = barbershop;
    _selectedBarber = null;
    _barbers = [];
    _isLoadingBarbers = true;
    notifyListeners();

    await fetchBarbersByShop(barbershop.id);
  }

  void selectBarber(Barber barber) {
    _selectedBarber = barber;
    notifyListeners();
  }

  void selectService(Service service) {
    _selectedService = service;
    notifyListeners();
  }

  // ===== API =====
  Future<void> fetchBarbershops() async {
    try {
      _barbershops = await BarbershopService.fetchBarbershops();
      notifyListeners();
    } catch (e) {
      debugPrint('Fetch barbershops error: $e');
    }
  }

  Future<void> fetchBarbers() async {
    try {
      _barbers = await BarbershopService.fetchBarbers();
      notifyListeners();
    } catch (e) {
      debugPrint('Fetch barbers error: $e');
    }
  }

  Future<void> fetchBarbersByShop(String shopId) async {
    _isLoadingBarbers = true;
    notifyListeners();
    try {
      _barbers = await BarbershopService.fetchBarbersByShop(shopId);
    } catch (e) {
      debugPrint('Fetch barbers by shop error: $e');
    } finally {
      _isLoadingBarbers = false;
      notifyListeners();
    }
  }

  // 🔥 Fetch profile barber
  Future<BarberProfile> fetchBarberProfile(String barberId) async {
    try {
      final profile = await BarbershopService.fetchBarberProfile(barberId);

      // Set selectedBarber để HomeScreen bấm Profile mở được
      _selectedBarber = Barber(
        id: profile.id,
        name: profile.name,
        imageUrl: profile.imageUrl,
        rating: profile.rating ?? 0,
        barbershopId: profile.barbershopId ?? '',
        specialties: profile.specialties,
      );
      notifyListeners();

      return profile;
    } catch (e) {
      debugPrint('Fetch barber profile error: $e');
      rethrow;
    }
  }

  // 🔥 Assign barber cho shop (admin)
  Future<void> assignBarberToShop(String barberId, String barbershopId) async {
    try {
      await BarbershopService.assignBarberToShop(barberId, barbershopId);
      notifyListeners();
    } catch (e) {
      debugPrint('Assign barber error: $e');
    }
  }

  void resetSelection() {
    _selectedBarbershop = null;
    _selectedBarber = null;
    _selectedService = null;
    _barbers = [];
    notifyListeners();
  }
}
