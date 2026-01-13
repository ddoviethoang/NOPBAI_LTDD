import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/booking_provider.dart';
import 'barbershop_selection_screen.dart';
import 'login_screen.dart';
import 'booking_detail_modal.dart';


class UserHomeScreen extends StatelessWidget {
  const UserHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bookingProvider = Provider.of<BookingProvider>(context);
    final userBookings = bookingProvider.bookings
        .where((b) => b.userId == Provider.of<AuthProvider>(context).currentUser?.id)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Bookings'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await Provider.of<AuthProvider>(context, listen: false).logout();
              if (context.mounted) {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                );
              }
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const BarbershopSelectionScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.add),
              label: const Text('New Booking'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
          ),
          Expanded(
            child: userBookings.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.calendar_today_outlined,
                          size: 64,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No bookings yet',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                color: Colors.grey[600],
                              ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Start by creating a new booking',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: Colors.grey[500],
                              ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: userBookings.length,
                    itemBuilder: (context, index) {
                      final booking = userBookings[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: booking.status == 'confirmed'
                                ? Colors.green
                                : booking.status == 'pending'
                                    ? Colors.orange
                                    : Colors.grey,
                            child: Icon(
                              booking.status == 'confirmed'
                                  ? Icons.check
                                  : booking.status == 'pending'
                                      ? Icons.access_time
                                      : Icons.cancel,
                              color: Colors.white,
                            ),
                          ),
                          title: Text('Booking #${booking.id.substring(8)}'),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(booking.formattedDateTime),
                              const SizedBox(height: 4),
                              Chip(
                                label: Text(booking.status.toUpperCase()),
                                labelStyle: const TextStyle(fontSize: 10),
                              ),
                            ],
                          ),
                          isThreeLine: true,
                          /// ✅ THÊM ĐOẠN NÀY
                          onTap: () {
                            showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              backgroundColor: Colors.transparent,
                              builder: (_) => BookingDetailModal(
                                booking: booking,
                                isUser: true,
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

