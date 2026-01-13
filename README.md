# Barbershop Booking App

A Flutter mobile application for barbershop booking with AI hairstyle suggestions.

## Features

- **User Authentication**: Login for both customers and barbershops
- **Barbershop Selection**: Browse and select from available barbershops
- **Barber Selection**: Choose from barbers at selected barbershop
- **Service Selection**: Select from available services (haircut, beard trim, etc.)
- **Time Slot Booking**: Choose date and time for appointment
- **AI Hairstyle Suggestions**: Upload photo and get AI-powered hairstyle recommendations
- **Booking Management**: View and manage bookings
- **Barbershop Dashboard**: Barbershop owners can view and confirm bookings
- **Notifications**: Receive notifications for booking confirmations

## User Flow

1. User logs in to the app
2. User selects a barbershop → sees & selects a barber → selects a service → selects a time slot
3. (Optional) User can use AI to suggest hairstyle:
   - Take a photo or upload an image
   - AI analyzes & recommends suitable hairstyles
4. User sends booking request
5. Barbershop login receives the booking → assigns the most suitable barber (simulated/fake assignment)
6. Barbershop confirms the booking
7. User receives a notification with the result

## Getting Started

### Prerequisites

- Flutter SDK (>=3.0.0)
- Dart SDK
- Android Studio / VS Code with Flutter extensions
- Android device or emulator / iOS device or simulator

### Installation

1. Clone the repository
2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Run the app:
   ```bash
   flutter run
   ```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/                   # Data models
│   ├── user.dart
│   ├── barbershop.dart
│   ├── barber.dart
│   ├── service.dart
│   ├── booking.dart
│   └── hairstyle_suggestion.dart
├── providers/                # State management
│   ├── auth_provider.dart
│   ├── barbershop_provider.dart
│   └── booking_provider.dart
├── screens/                   # UI screens
│   ├── splash_screen.dart
│   ├── login_screen.dart
│   ├── user_home_screen.dart
│   ├── barbershop_selection_screen.dart
│   ├── barber_selection_screen.dart
│   ├── service_selection_screen.dart
│   ├── time_slot_selection_screen.dart
│   ├── ai_hairstyle_screen.dart
│   ├── booking_confirmation_screen.dart
│   └── barbershop_home_screen.dart
├── services/                  # Services
│   └── notification_service.dart
└── data/                      # Mock data
    └── mock_data.dart
```

## Demo Credentials

For demo purposes, any email/password combination will work for login. Use the toggle switch on the login screen to switch between user and barbershop login modes.

## Technologies Used

- **Flutter**: UI framework
- **Provider**: State management
- **Image Picker**: For photo selection
- **Flutter Local Notifications**: For push notifications
- **Intl**: For date/time formatting

## Notes

- All data is currently simulated/mocked for demonstration purposes
- AI hairstyle suggestions are simulated with mock recommendations
- Barbershop assignment is automated (selects barber with highest rating)
- Notifications require proper platform configuration (Android/iOS)

## Future Enhancements

- Real backend API integration
- Real AI/ML integration for hairstyle suggestions
- Payment integration
- Real-time chat
- Booking history and reviews
- Push notifications via Firebase

