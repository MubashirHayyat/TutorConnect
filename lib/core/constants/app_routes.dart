class AppRoutes {
  // Auth routes
  static const String splash = '/';
  static const String login = '/login';

  // Student routes
  static const String studentHome = '/student/home';
  static const String bookingHistory = '/student/bookings';
  static const String savedLocations = '/student/locations';
  static const String tutorFilter = '/student/filter';

  // Tutor routes
  static const String tutorDetails = '/tutor/:id';
  static const String teacherDashboard = '/teacher/dashboard';
  static const String teacherWallet = '/teacher/wallet';
  static const String travelRadius = '/teacher/radius';

  // Chat routes
  static const String chat = '/chat/:id';
  static const String customOffer = '/chat/offer';
  static const String teacherMessages = '/teacher/messages';

  // Profile routes
  static const String studentProfile = '/student/profile';
  static const String teacherProfile = '/teacher/profile';
}

