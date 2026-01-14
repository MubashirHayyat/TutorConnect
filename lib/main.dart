import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'core/theme/app_theme.dart';
import 'core/constants/app_routes.dart';
import 'features/auth/presentation/screens/splash_screen.dart';
import 'features/auth/presentation/screens/login_screen.dart';
import 'features/student/presentation/screens/home_screen.dart';
import 'features/booking/presentation/screens/booking_history_screen.dart';
import 'features/student/presentation/screens/saved_locations_screen.dart';
import 'features/student/presentation/screens/tutor_filter_screen.dart';
import 'features/tutor/presentation/screens/tutor_details_screen.dart';
import 'features/tutor/presentation/screens/teacher_dashboard_screen.dart';
import 'features/tutor/presentation/screens/teacher_wallet_screen.dart';
import 'features/tutor/presentation/screens/travel_radius_screen.dart';
import 'features/tutor/presentation/screens/teacher_messages_screen.dart';
import 'features/chat/presentation/screens/chat_screen.dart';
import 'features/chat/presentation/screens/custom_offer_screen.dart';
import 'features/profile/presentation/screens/student_profile_screen.dart';
import 'features/profile/presentation/screens/teacher_profile_screen.dart';

void main() {
  runApp(const ProviderScope(child: TutorApp()));
}

class TutorApp extends ConsumerWidget {
  const TutorApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = GoRouter(
      initialLocation: AppRoutes.splash,
      routes: [
        // Auth routes
        GoRoute(path: AppRoutes.splash, builder: (context, state) => const SplashScreen()),
        GoRoute(path: AppRoutes.login, builder: (context, state) => const LoginScreen()),
        
        // Student routes
        GoRoute(path: AppRoutes.studentHome, builder: (context, state) => const StudentHomeScreen()),
        GoRoute(path: AppRoutes.bookingHistory, builder: (context, state) => const BookingHistoryScreen()),
        GoRoute(path: AppRoutes.savedLocations, builder: (context, state) => const SavedLocationsScreen()),
        GoRoute(path: AppRoutes.tutorFilter, builder: (context, state) => const TutorFilterScreen()),
        
        // Tutor routes
        GoRoute(path: AppRoutes.tutorDetails, builder: (context, state) => const TutorDetailsScreen()),
        GoRoute(path: AppRoutes.teacherDashboard, builder: (context, state) => const TeacherDashboardScreen()),
        GoRoute(path: AppRoutes.teacherWallet, builder: (context, state) => const TeacherWalletScreen()),
        GoRoute(path: AppRoutes.travelRadius, builder: (context, state) => const TravelRadiusScreen()),
        
        // Chat routes
        GoRoute(path: AppRoutes.chat, builder: (context, state) => const ChatScreen()),
        GoRoute(path: AppRoutes.customOffer, builder: (context, state) => const CustomOfferScreen()),
        GoRoute(path: AppRoutes.teacherMessages, builder: (context, state) => const TeacherMessagesScreen()),
        
        // Profile routes
        GoRoute(path: AppRoutes.studentProfile, builder: (context, state) => const StudentProfileScreen()),
        GoRoute(path: AppRoutes.teacherProfile, builder: (context, state) => const TeacherProfileScreen()),
      ],
    );

    return MaterialApp.router(
      title: 'Tutor Marketplace',
      theme: AppTheme.lightTheme,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}
