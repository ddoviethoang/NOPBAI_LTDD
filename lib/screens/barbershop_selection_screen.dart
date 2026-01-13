import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/barbershop_provider.dart';
import 'barber_selection_screen.dart';

class BarbershopSelectionScreen extends StatelessWidget {
  const BarbershopSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final barbershopProvider = Provider.of<BarbershopProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Barbershop'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: barbershopProvider.barbershops.length,
        itemBuilder: (context, index) {
          final barbershop = barbershopProvider.barbershops[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: InkWell(
              onTap: () {
                barbershopProvider.selectBarbershop(barbershop);
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const BarberSelectionScreen(),
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        barbershop.imageUrl,
                        width: 100,
                        height: 100,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 100,
                            height: 100,
                            color: Colors.grey[300],
                            child: const Icon(Icons.store),
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            barbershop.name,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            barbershop.address,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: Colors.grey[600],
                                ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Icon(Icons.star, color: Colors.amber, size: 20),
                              const SizedBox(width: 4),
                              Text(
                                barbershop.rating.toString(),
                                style: Theme.of(context).textTheme.bodyLarge,
                              ),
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

