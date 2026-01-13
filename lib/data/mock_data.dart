import '../models/barbershop.dart';
import '../models/barber.dart';
import '../models/service.dart';

class MockData {
  static final List<Barbershop> barbershops = [
    Barbershop(
      id: 'shop_1',
      name: 'Classic Cuts',
      address: '123 Main Street, City Center',
      imageUrl: 'https://via.placeholder.com/300x200?text=Classic+Cuts',
      rating: 4.8,
      barberIds: ['barber_1', 'barber_2'],
    ),
    Barbershop(
      id: 'shop_2',
      name: 'Modern Styles',
      address: '456 Oak Avenue, Downtown',
      imageUrl: 'https://via.placeholder.com/300x200?text=Modern+Styles',
      rating: 4.6,
      barberIds: ['barber_3', 'barber_4'],
    ),
    Barbershop(
      id: 'shop_3',
      name: 'Elite Barbers',
      address: '789 Pine Road, Uptown',
      imageUrl: 'https://via.placeholder.com/300x200?text=Elite+Barbers',
      rating: 4.9,
      barberIds: ['barber_5'],
    ),
  ];

  static final List<Barber> barbers = [
    Barber(
      id: 'barber_1',
      name: 'Mike Johnson',
      imageUrl: 'https://via.placeholder.com/150?text=Mike',
      rating: 4.9,
      specialties: ['Fade', 'Classic Cut', 'Beard Trim'],
      barbershopId: 'shop_1',
    ),
    Barber(
      id: 'barber_2',
      name: 'David Smith',
      imageUrl: 'https://via.placeholder.com/150?text=David',
      rating: 4.7,
      specialties: ['Pompadour', 'Undercut', 'Line Up'],
      barbershopId: 'shop_1',
    ),
    Barber(
      id: 'barber_3',
      name: 'James Wilson',
      imageUrl: 'https://via.placeholder.com/150?text=James',
      rating: 4.8,
      specialties: ['Modern Fade', 'Textured Cut', 'Beard Styling'],
      barbershopId: 'shop_2',
    ),
    Barber(
      id: 'barber_4',
      name: 'Robert Brown',
      imageUrl: 'https://via.placeholder.com/150?text=Robert',
      rating: 4.6,
      specialties: ['Classic Cut', 'Shave', 'Hair Styling'],
      barbershopId: 'shop_2',
    ),
    Barber(
      id: 'barber_5',
      name: 'Chris Taylor',
      imageUrl: 'https://via.placeholder.com/150?text=Chris',
      rating: 5.0,
      specialties: ['Premium Cut', 'Design', 'Full Service'],
      barbershopId: 'shop_3',
    ),
  ];

  static final List<Service> services = [
    Service(
      id: 'service_1',
      name: 'Classic Haircut',
      description: 'Traditional haircut with styling',
      price: 25.00,
      durationMinutes: 30,
    ),
    Service(
      id: 'service_2',
      name: 'Fade Cut',
      description: 'Modern fade with precision',
      price: 35.00,
      durationMinutes: 45,
    ),
    Service(
      id: 'service_3',
      name: 'Beard Trim',
      description: 'Professional beard shaping and trimming',
      price: 15.00,
      durationMinutes: 20,
    ),
    Service(
      id: 'service_4',
      name: 'Haircut + Beard',
      description: 'Complete grooming package',
      price: 40.00,
      durationMinutes: 60,
    ),
    Service(
      id: 'service_5',
      name: 'Premium Styling',
      description: 'Full service with premium products',
      price: 50.00,
      durationMinutes: 75,
    ),
  ];
}

