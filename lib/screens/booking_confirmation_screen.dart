import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/auth_provider.dart';
import '../providers/barbershop_provider.dart';
import '../providers/booking_provider.dart';
import '../services/notification_service.dart';
import 'user_home_screen.dart';

class BookingConfirmationScreen extends StatelessWidget {
  const BookingConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final barbershopProvider = Provider.of<BarbershopProvider>(context);
    final bookingProvider = Provider.of<BookingProvider>(context);

    final selectedBarbershop = barbershopProvider.selectedBarbershop;
    final selectedBarber = barbershopProvider.selectedBarber;
    final selectedService = barbershopProvider.selectedService;
    final selectedDateTime = bookingProvider.selectedDateTime;
    final aiSuggestion = bookingProvider.aiHairstyleSuggestion;

    if (selectedBarbershop == null ||
        selectedBarber == null ||
        selectedService == null ||
        selectedDateTime == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Booking Confirmation')),
        body: const Center(child: Text('Missing booking information')),
      );
    }

    // ================= CONFIRM BOOKING =================
    Future<void> _confirmBooking() async {
      final userId = authProvider.currentUser?.id ?? 'user_1';
      try {
        // Tạo booking
        final bookingId = await bookingProvider.createBooking(
          userId: userId,
          barbershopId: selectedBarbershop.id,
          barberId: selectedBarber.id,
          serviceId: selectedService.id,
          dateTime: selectedDateTime,
          aiSuggestion: aiSuggestion,
        );

        // Confirm booking với actorId + role
        await bookingProvider.confirmBooking(
          bookingId: bookingId,
          actorId: userId,
          role: 'User',
        );

        // Gửi notification
        await NotificationService.showBookingNotification(
          title: 'Booking Confirmed!',
          body: 'Your booking at ${selectedBarbershop.name} has been confirmed.',
        );

        if (context.mounted) {
          bookingProvider.clearSelection();
          barbershopProvider.resetSelection();
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (_) => const UserHomeScreen()),
                (route) => false,
          );
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Booking confirmed! Check your notifications.'),
              backgroundColor: Colors.green,
            ),
          );
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error confirming booking: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }

    // ================= UI =================
    return Scaffold(
      appBar: AppBar(
        title: const Text('Confirm Booking'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Barbershop info
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Barbershop',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      selectedBarbershop.name,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    Text(
                      selectedBarbershop.address,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Barber info
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Barber',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      selectedBarber.name,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 18),
                        const SizedBox(width: 4),
                        Text(selectedBarber.rating.toString()),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Service info
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Service',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      selectedService.name,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    Text(
                      selectedService.description ?? 'No description available',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '\$${selectedService.price.toStringAsFixed(2)} • ${selectedService.durationMinutes} min',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Date & Time
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Date & Time',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      DateFormat('EEEE, MMMM dd, yyyy').format(selectedDateTime),
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    Text(
                      DateFormat('hh:mm a').format(selectedDateTime),
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
            ),

            // AI Suggestion
            if (aiSuggestion != null) ...[
              const SizedBox(height: 12),
              Card(
                color: Colors.blue[50],
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      Icon(Icons.auto_awesome, color: Colors.blue[700]),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'AI Suggestion',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(color: Colors.blue[900]),
                            ),
                            Text(
                              aiSuggestion,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(color: Colors.blue[900]),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],

            const SizedBox(height: 32),

            // Confirm button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _confirmBooking,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Confirm Booking'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
