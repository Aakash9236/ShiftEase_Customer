import 'package:customer_app/core/core.dart';
import 'package:go_router/go_router.dart';

import '../features/auth/presentation/login_screen.dart';
import '../features/auth/presentation/onboarding_screen.dart';
import '../features/auth/presentation/otp_screen.dart';
import '../features/auth/presentation/profile_setup_screen.dart';
import '../features/auth/presentation/splash_screen.dart';
import '../features/bookings/presentation/booking_detail_screen.dart';
import '../features/bookings/presentation/create_home_service_screen.dart';
import '../features/bookings/presentation/create_shifting_screen.dart';
import '../features/bookings/presentation/create_vehicle_rental_screen.dart';
import '../features/bookings/presentation/live_tracking_screen.dart';
import '../features/home/presentation/customer_shell_screen.dart';
import '../features/notifications/presentation/notifications_screen.dart';
import '../features/payments/presentation/payment_checkout_screen.dart';
import '../features/profile/presentation/addresses_screen.dart';
import '../features/profile/presentation/profile_edit_screen.dart';

GoRouter createCustomerRouter(AuthBloc authBloc) {
  final refreshNotifier = BlocListenable(authBloc.stream);

  return GoRouter(
    initialLocation: '/splash',
    refreshListenable: refreshNotifier,
    redirect: (context, state) {
      final auth = authBloc.state;
      final loc = state.matchedLocation;

      const publicRoutes = {'/splash', '/onboarding', '/login', '/otp'};
      final isPublic = publicRoutes.contains(loc);

      if (auth.status == AuthStatus.unknown) {
        return loc == '/splash' ? null : '/splash';
      }

      if (auth.status == AuthStatus.unauthenticated) {
        return isPublic && loc != '/splash' ? null : '/onboarding';
      }

      if (auth.status == AuthStatus.authenticated) {
        if (loc == '/splash' || loc == '/onboarding' || loc == '/login' || loc == '/otp') {
          return auth.isNewUser ? '/profile-setup' : '/home';
        }
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/splash',
        builder: (_, _) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (_, _) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (_, _) => const LoginScreen(),
      ),
      GoRoute(
        path: '/otp',
        builder: (_, state) {
          final extra = state.extra is Map<String, dynamic>
              ? state.extra as Map<String, dynamic>
              : const <String, dynamic>{};
          return OtpScreen(
            mobileNumber: (extra['mobileNumber'] ?? '').toString(),
            devMockOtp: extra['devMockOtp']?.toString(),
          );
        },
      ),
      GoRoute(
        path: '/profile-setup',
        builder: (_, _) => const ProfileSetupScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (_, state) {
          final tabIndex = int.tryParse(state.uri.queryParameters['tab'] ?? '0') ?? 0;
          return CustomerShellScreen(initialTab: tabIndex.clamp(0, 3));
        },
      ),
      GoRoute(
        path: '/addresses',
        builder: (_, state) {
          final selectMode = state.uri.queryParameters['select'] == 'true';
          return AddressesScreen(selectMode: selectMode);
        },
      ),
      GoRoute(
        path: '/profile-edit',
        builder: (_, _) => const ProfileEditScreen(),
      ),
      GoRoute(
        path: '/notifications',
        builder: (_, _) => const NotificationsScreen(),
      ),
      GoRoute(
        path: '/book/home-service',
        builder: (_, state) => CreateHomeServiceScreen(
          initialCategoryId: state.uri.queryParameters['categoryId'],
          initialServiceId: state.uri.queryParameters['serviceId'],
        ),
      ),
      GoRoute(
        path: '/book/shifting',
        builder: (_, state) => CreateShiftingScreen(
          initialType: state.uri.queryParameters['type'] ?? 'HOME_SHIFTING',
        ),
      ),
      GoRoute(
        path: '/book/vehicle-rental',
        builder: (_, _) => const CreateVehicleRentalScreen(),
      ),
      GoRoute(
        path: '/bookings/:id',
        builder: (_, state) => BookingDetailScreen(
          bookingId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: '/bookings/:id/tracking',
        builder: (_, state) => LiveTrackingScreen(
          bookingId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: '/bookings/:id/pay',
        builder: (_, state) => PaymentCheckoutScreen(
          bookingId: state.pathParameters['id']!,
        ),
      ),
    ],
  );
}
