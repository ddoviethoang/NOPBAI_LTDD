import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/booking.dart';
import '../providers/booking_provider.dart';
import '../providers/auth_provider.dart';
import 'login_screen.dart';

class BarberHomeScreen extends StatefulWidget {
  final String barberId;
  const BarberHomeScreen({super.key, required this.barberId});

  @override
  State<BarberHomeScreen> createState() => _BarberHomeScreenState();
}

class _BarberHomeScreenState extends State<BarberHomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<BookingProvider>(context, listen: false)
          .fetchBookingsByBarber(widget.barberId);
    });
  }

  void _logout() async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    await authProvider.logout();
    if (!mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
          (route) => false,
    );
  }

  void _showBookingModal(Booking booking) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return DraggableScrollableSheet(
          initialChildSize: 0.5,
          maxChildSize: 0.8,
          minChildSize: 0.3,
          builder: (context, scrollController) {
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              ),
              padding: EdgeInsets.all(16),
              child: SingleChildScrollView(
                controller: scrollController,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Booking Detail', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    SizedBox(height: 12),
                    Text('User: ${booking.userId}'),
                    Text('Service: ${booking.serviceId}'),
                    Text('Time: ${booking.formattedDateTime}'),
                    Text('Status: ${booking.status}'),
                    SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                            onPressed: () async {
                              try {
                                await Provider.of<BookingProvider>(context, listen: false)
                                    .confirmBooking(
                                  bookingId: booking.id,
                                  actorId: widget.barberId,
                                  role: 'Barber',
                                );
                                Navigator.pop(context);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Booking confirmed!')),
                                );
                              } catch (e) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Error: $e')),
                                );
                              }
                            },
                            child: Text('Confirm'),
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                            onPressed: () async {
                              try {
                                await Provider.of<BookingProvider>(context, listen: false)
                                    .cancelBooking(
                                  bookingId: booking.id,
                                  actorId: widget.barberId,
                                  role: 'Barber',
                                );
                                Navigator.pop(context);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Booking cancelled!')),
                                );
                              } catch (e) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Error: $e')),
                                );
                              }
                            },
                            child: Text('Cancel'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Barber Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _logout,
            tooltip: 'Logout',
          ),
        ],
      ),
      body: Consumer<BookingProvider>(
        builder: (context, bookingProvider, _) {
          // Hiển thị tất cả booking của barber, không lọc pending để test
          final barberBookings = bookingProvider.bookings
              .where((b) => b.barberId == widget.barberId)
              .toList()
            ..sort((a, b) => a.bookingTime.compareTo(b.bookingTime));

          if (barberBookings.isEmpty) {
            return const Center(child: Text('No bookings yet.'));
          }

          return RefreshIndicator(
            onRefresh: () async {
              await bookingProvider.fetchBookingsByBarber(widget.barberId);
            },
            child: ListView.builder(
              itemCount: barberBookings.length,
              itemBuilder: (context, index) {
                final booking = barberBookings[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                  child: ListTile(
                    title: Text('User: ${booking.userId}'),
                    subtitle: Text(
                      'Time: ${booking.formattedDateTime}\nService: ${booking.serviceId}\nStatus: ${booking.status}',
                    ),
                    trailing: Icon(Icons.arrow_forward_ios),
                    onTap: () => _showBookingModal(booking),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
