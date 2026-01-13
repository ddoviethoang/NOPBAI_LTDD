import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/barbershop_provider.dart';
import 'service_selection_screen.dart';

class BarberSelectionScreen extends StatelessWidget {
  const BarberSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<BarbershopProvider>(context);

    if (provider.selectedBarbershop == null) {
      return const Scaffold(
        body: Center(child: Text('Please select a barbershop first')),
      );
    }

    if (provider.isLoadingBarbers) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (provider.barbers.isEmpty) {
      return const Scaffold(
        body: Center(child: Text('Shop này chưa có barber')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Barber'),
        leading: BackButton(),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: provider.barbers.length,
        itemBuilder: (context, index) {
          final barber = provider.barbers[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: InkWell(
              onTap: () {
                provider.selectBarber(barber);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ServiceSelectionScreen(),
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundImage: barber.imageUrl.isNotEmpty
                          ? NetworkImage(barber.imageUrl)
                          : null,
                      child: barber.imageUrl.isEmpty
                          ? const Icon(Icons.person, size: 40)
                          : null,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            barber.name,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              const Icon(Icons.star, size: 16, color: Colors.amber),
                              const SizedBox(width: 4),
                              Text(barber.rating.toString()),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
