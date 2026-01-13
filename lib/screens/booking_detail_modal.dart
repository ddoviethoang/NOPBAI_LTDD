import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/booking.dart';
import '../providers/booking_provider.dart';

class BookingDetailModal extends StatelessWidget {
  final Booking booking;
  final bool isUser; // true nếu là user xem, false nếu barber

  const BookingDetailModal({
    super.key,
    required this.booking,
    this.isUser = true,
  });

  @override
  Widget build(BuildContext context) {
    final bookingProvider = Provider.of<BookingProvider>(
      context,
      listen: false,
    );

    Future<void> _confirm() async {
      try {
        await bookingProvider.confirmBooking(
          bookingId: booking.id,
          actorId: isUser ? booking.userId : booking.barberId,
          role: isUser ? 'User' : 'Barber',
        );
        if (context.mounted) Navigator.pop(context);
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error confirming booking: $e')),
          );
        }
      }
    }

    Future<void> _cancel() async {
      try {
        await bookingProvider.cancelBooking(
          bookingId: booking.id,
          actorId: isUser ? booking.userId : booking.barberId,
          role: isUser ? 'User' : 'Barber',
        );
        if (context.mounted) Navigator.pop(context);
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error cancelling booking: $e')),
          );
        }
      }
    }

    Future<void> _delete() async {
      try {
        await bookingProvider.deleteBooking(booking.id);
        if (context.mounted) Navigator.pop(context);
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error deleting booking: $e')),
          );
        }
      }
    }

    final status = booking.status.toLowerCase();

    /// ❗ KHÔNG BỌC GestureDetector Ở NGOÀI
    return DraggableScrollableSheet(
      initialChildSize: 0.5,
      minChildSize: 0.3,
      maxChildSize: 0.8,
      builder: (_, controller) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
        padding: const EdgeInsets.all(16),
        child: ListView(
          controller: controller,
          children: [
            Center(
              child: Container(
                width: 50,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
            const SizedBox(height: 16),

            Text(
              'Booking Details',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),

            Text('Service: ${booking.serviceName ?? booking.serviceId}'),
            Text('Barber: ${booking.barberName ?? booking.barberId}'),
            Text('Barbershop: ${booking.barbershopName ?? booking.barbershopId}'),
            Text('Time: ${booking.formattedDateTime}'),
            Text('Status: ${booking.status}'),

            if (booking.aiHairstyleSuggestion != null)
              Text('AI Suggestion: ${booking.aiHairstyleSuggestion}'),

            const SizedBox(height: 24),

            /// ⏳ PENDING → CONFIRM / CANCEL
            if (status == 'pending') ...[
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _confirm,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                      ),
                      child: const Text('Confirm'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _cancel,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                      ),
                      child: const Text('Cancel'),
                    ),
                  ),
                ],
              ),
            ]

            /// ❌ CANCELLED → DELETE
            else if (status.contains('cancel')) ...[
              ElevatedButton.icon(
                onPressed: _delete,
                icon: const Icon(Icons.delete),
                label: const Text('Delete booking'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey,
                ),
              ),
            ]

            /// ✅ KHÁC
            else
              Center(
                child: Text('This booking is already ${booking.status}.'),
              ),
          ],
        ),
      ),
    );
  }
}
