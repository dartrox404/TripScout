import 'package:go_router/go_router.dart';
import 'package:tripscout/features/pages/detailpage.dart';
import 'package:tripscout/features/pages/homepage.dart';
import 'package:tripscout/features/pages/onboard.dart';

class AppRoute {
  static final GoRouter apprute = GoRouter(
    initialLocation: '/onboard',
    routes: [
      GoRoute(path: '/home', builder: (context, state) => const Homepage()),
      GoRoute(path: '/onboard', builder: (context, state) => const Onboard()),
      GoRoute(path: '/detail', builder: (context, state) => const Detailpage()),
    ],
  );
}
