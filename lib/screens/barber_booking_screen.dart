import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/booking_provider.dart';
import 'booking_detail_modal.dart';
import '../models/booking.dart';

class BarberBookingScreen extends StatelessWidget {
  final String barberId;

  const BarberBookingScreen({required this.barberId, super.key});

  @override
  Widget build(BuildContext context) {
    // Khi vào screen, load bookings cho barber
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<BookingProvider>(context, listen: false)
          .fetchBookingsByBarber(barberId);
    });

    return Scaffold(
      appBar: AppBar(title: const Text('Bookings Assigned to You')),
      body: Consumer<BookingProvider>(
        builder: (ctx, bookingProvider, _) {
          final bookings = bookingProvider.bookings
              .where((b) => b.barberId == barberId)
              .toList()
            ..sort((a, b) => a.bookingTime.compareTo(b.bookingTime));

          if (bookings.isEmpty) {
            return const Center(child: Text('No bookings yet.'));
          }

          return ListView.builder(
            itemCount: bookings.length,
            itemBuilder: (ctx, i) {
              final b = bookings[i];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  title: Text(b.serviceName ?? b.serviceId),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('User: ${b.userName ?? b.userId}'), // ✅ Hiển thị tên user nếu có
                      Text('Time: ${b.formattedDateTime}'),
                      Text('Barbershop: ${b.barbershopName ?? b.barbershopId}'),
                      Text('Status: ${b.status}'),
                    ],
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      builder: (_) => BookingDetailModal(
                        booking: b,
                        isUser: false,
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
