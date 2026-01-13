import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/barbershop_provider.dart';
import '../models/barber_profile.dart';

class BarberProfileScreen extends StatefulWidget {
  final String barberId;
  const BarberProfileScreen({super.key, required this.barberId});

  @override
  State<BarberProfileScreen> createState() => _BarberProfileScreenState();
}

class _BarberProfileScreenState extends State<BarberProfileScreen> {
  BarberProfile? _barber;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadBarberProfile();
  }

  Future<void> _loadBarberProfile() async {
    final provider = Provider.of<BarbershopProvider>(context, listen: false);
    try {
      final profile = await provider.fetchBarberProfile(widget.barberId);
      setState(() {
        _barber = profile;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      debugPrint("Error loading barber profile: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Không thể tải thông tin barber")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Barber Profile"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _barber == null
          ? const Center(child: Text("Barber không tồn tại"))
          : RefreshIndicator(
        onRefresh: _loadBarberProfile,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              CircleAvatar(
                radius: 60,
                backgroundImage: _barber!.imageUrl.isNotEmpty
                    ? NetworkImage(_barber!.imageUrl)
                    : null,
                child: _barber!.imageUrl.isEmpty
                    ? const Icon(Icons.person, size: 60)
                    : null,
              ),
              const SizedBox(height: 16),
              Text(
                _barber!.name,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  StarRating(rating: _barber!.rating ?? 0),
                  const SizedBox(width: 4),
                  Text(
                    '${(_barber!.rating ?? 0).toStringAsFixed(1)}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ListTile(
                leading: const Icon(Icons.store),
                title: const Text("Barbershop"),
                subtitle:
                Text(_barber!.barbershopName ?? "Chưa có"),
              ),
              const SizedBox(height: 16),
              if (_barber!.specialties.isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Specialties:",
                      style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 40,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: _barber!.specialties.length,
                        itemBuilder: (context, index) {
                          return Chip(
                              label: Text(_barber!.specialties[index]));
                        },
                        separatorBuilder: (context, index) =>
                        const SizedBox(width: 8),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Widget hiển thị rating dạng sao
class StarRating extends StatelessWidget {
  final double rating; // 0.0 -> 5.0
  final double size;
  const StarRating({super.key, required this.rating, this.size = 20});

  @override
  Widget build(BuildContext context) {
    List<Widget> stars = [];
    int fullStars = rating.floor();
    bool hasHalf = (rating - fullStars) >= 0.5;

    for (int i = 0; i < fullStars; i++) {
      stars.add(Icon(Icons.star, color: Colors.amber, size: size));
    }
    if (hasHalf) stars.add(Icon(Icons.star_half, color: Colors.amber, size: size));
    while (stars.length < 5) {
      stars.add(Icon(Icons.star_border, color: Colors.amber, size: size));
    }

    return Row(mainAxisSize: MainAxisSize.min, children: stars);
  }
}
