
import 'package:go_router/go_router.dart';
import 'package:web_gestion_tenis/presentation/screens/home_screen.dart';
import 'package:web_gestion_tenis/presentation/screens/jugadores_screen.dart';
import 'package:web_gestion_tenis/presentation/screens/temasConfig_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/temas',
      builder: (context, state) => TemasConfigScreen(),
    ),
    GoRoute(
      path: '/jugadores',
      builder: (context, state) => JugadoresScreen(),
    ),
    GoRoute(
      path: '/partidos',
      builder: (context, state) => const HomeScreen(),
    ),
  ]
);