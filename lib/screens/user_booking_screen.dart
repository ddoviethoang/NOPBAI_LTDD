import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/booking_provider.dart';
import 'booking_detail_modal.dart';

class UserBookingScreen extends StatefulWidget {
  final String userId;

  const UserBookingScreen({required this.userId, super.key});

  @override
  State<UserBookingScreen> createState() => _UserBookingScreenState();
}

class _UserBookingScreenState extends State<UserBookingScreen> {
  @override
  void initState() {
    super.initState();

    /// ✅ GỌI DUY NHẤT 1 LẦN
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<BookingProvider>()
          .fetchBookingsByUser(widget.userId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your Bookings')),
      body: Consumer<BookingProvider>(
        builder: (context, bookingProvider, _) {
          final bookings = bookingProvider.bookings
              .where((b) => b.userId == widget.userId)
              .toList();

          if (bookings.isEmpty) {
            return const Center(child: Text('No bookings yet.'));
          }

          return ListView.builder(
            itemCount: bookings.length,
            itemBuilder: (context, index) {
              final b = bookings[index];
              final isCancelled =
              b.status.toLowerCase().contains('cancel');

              return Card(
                margin:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: InkWell(
                  onTap: () {
                    print('TAP BOOKING ${b.id}'); // 👈 TEST
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (_) => BookingDetailModal(
                        booking: b,
                        isUser: true,
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              Text(
                                b.serviceName ?? b.serviceId,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold),
                              ),
                              Text(b.formattedDateTime),
                              Text(
                                  '${b.barberName ?? b.barberId} @ ${b.barbershopName ?? b.barbershopId}'),
                              Text('Status: ${b.status}'),
                            ],
                          ),
                        ),
                        if (isCancelled)
                          IconButton(
                            icon: const Icon(Icons.delete,
                                color: Colors.red),
                            onPressed: () async {
                              await bookingProvider
                                  .deleteBooking(b.id);
                            },
                          )
                        else
                          const Icon(Icons.chevron_right),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
