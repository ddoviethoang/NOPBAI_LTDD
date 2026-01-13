import 'package:flutter/foundation.dart';
import '../models/barbershop.dart';
import '../models/barber.dart';
import '../models/service.dart';
import '../services/barbershop_service.dart';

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

  Future<void> fetchBarbersByShop(String shopId) async {
    try {
      _barbers = await BarbershopService.fetchBarbersByShop(shopId);
    } catch (e) {
      debugPrint('Fetch barbers by shop error: $e');
    } finally {
      _isLoadingBarbers = false;
      notifyListeners();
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
