import 'package:go_router/go_router.dart';
import '../models/pin_model.dart';

import '../screens/home_screen.dart';
import '../screens/pin_detail_screen.dart';
import '../screens/create_pin_screen.dart';
import '../screens/profile_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'home',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/detail',
      name: 'detail',
      builder: (context, state) {
        final pin = state.extra as Pin;
        return PinDetailScreen(pin: pin);
      },
    ),
    GoRoute(
      path: '/create',
      name: 'create',
      builder: (context, state) => const CreatePinScreen(),
    ),
    GoRoute(
      path: '/profile',
      name: 'profile',
      builder: (context, state) => const ProfileScreen(),
    ),
  ],
);