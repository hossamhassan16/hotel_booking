class AppConstants {
  // API Keys
  static const String stripePublishableKey = 'pk_test_51RdgOcBCJLT3Lwwbm6bgHn3FcSzKhVsxLW6MHq442TmdVSBmZNMoT43M9TA1Ga9RZcbBPYO3GTY41EyKYY54gQyf00kRUqLOq6';
  
  // Firebase Collections
  static const String usersCollection = 'users';
  static const String ownersCollection = 'owners';
  static const String hotelsCollection = 'hotels';
  static const String placesCollection = 'places';
  static const String bookingsCollection = 'bookings';
  
  // User Roles
  static const String userRole = 'User';
  static const String ownerRole = 'Owner';
  
  // Routes
  static const String loginRoute = '/login';
  static const String signupRoute = '/signup';
  static const String homeRoute = '/home';
  static const String profileRoute = '/profile';
  static const String bookingsRoute = '/bookings';
  static const String walletRoute = '/wallet';
  static const String detailsRoute = '/details';
  
  // Error Messages
  static const String networkError = 'Network error occurred';
  static const String unknownError = 'An unknown error occurred';
  static const String authError = 'Authentication failed';
}
