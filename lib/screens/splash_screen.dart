import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import 'login_screen.dart';
import 'user_home_screen.dart';
import 'barber_home_screen.dart' as barber_screen;
import 'barbershop_home_screen.dart' as shop_screen;

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkAuth();
  }

  Future<void> _checkAuth() async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);

    // Load session từ SharedPreferences
    await authProvider.loadUserFromPrefs();

    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;

    if (authProvider.isAuthenticated) {
      final user = authProvider.currentUser!;

      if (user.role == 'Barber') {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (_) => const BarberHomeScreenWrapper(),
          ),
        );
      } else if (user.role == 'Barbershop') {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const shop_screen.BarbershopHomeScreen()),
        );
      } else {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const UserHomeScreen()),
        );
      }
    } else {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.content_cut,
              size: 100,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 20),
            Text(
              'Barbershop Booking',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 40),
            const CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}

// Wrapper để BarberHomeScreen luôn lấy barberId từ session
class BarberHomeScreenWrapper extends StatelessWidget {
  const BarberHomeScreenWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final barberId = authProvider.currentUser!.barberId!;
    return barber_screen.BarberHomeScreen(barberId: barberId);
  }
}
