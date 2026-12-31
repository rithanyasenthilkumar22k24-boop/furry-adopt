import 'package:material_ui/material_ui.dart';

import '../admin/screens/admin_dashboard_screen.dart';
import '../auth/screens/login_screen.dart';
import '../auth/screens/register_screen.dart';
import '../screens/adoption_requests_screen.dart';
import '../screens/explore_dogs_screen.dart';
import '../screens/favorites_screen.dart';
import '../screens/main_shell_screen.dart';
import '../screens/settings_screen.dart';
import '../screens/welcome_screen.dart';

abstract final class AppRoutes {
  static const welcome = '/welcome';
  static const login = '/login';
  static const register = '/register';
  static const home = '/home';
  static const explore = '/explore';
  static const favorites = '/favorites';
  static const adoptionRequests = '/adoption-requests';
  static const profile = '/profile';
  static const settings = '/settings';
  static const adminDashboard = '/admin';

  static Route<dynamic> onGenerateRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case welcome:
        return MaterialPageRoute<void>(
          settings: routeSettings,
          builder: (context) => WelcomeScreen(
            onGetStarted: () => Navigator.of(context).pushReplacementNamed(home),
            onLogin: () => Navigator.of(context).pushNamed(login),
            onRegister: () => Navigator.of(context).pushNamed(register),
          ),
        );
      case login:
        return MaterialPageRoute<void>(
          settings: routeSettings,
          builder: (_) => const LoginScreen(),
        );
      case register:
        return MaterialPageRoute<void>(
          settings: routeSettings,
          builder: (_) => const RegisterScreen(),
        );
      case home:
        return MaterialPageRoute<void>(
          settings: routeSettings,
          builder: (_) => const MainShellScreen(initialIndex: 0),
        );
      case explore:
        return MaterialPageRoute<void>(
          settings: routeSettings,
          builder: (_) => const ExploreDogsScreen(showAppBar: true),
        );
      case favorites:
        return MaterialPageRoute<void>(
          settings: routeSettings,
          builder: (_) => const FavoritesScreen(showAppBar: true),
        );
      case adoptionRequests:
        return MaterialPageRoute<void>(
          settings: routeSettings,
          builder: (_) => const AdoptionRequestsScreen(showAppBar: true),
        );
      case profile:
        return MaterialPageRoute<void>(
          settings: routeSettings,
          builder: (_) => const MainShellScreen(initialIndex: 4),
        );
      case settings:
        return MaterialPageRoute<void>(
          settings: routeSettings,
          builder: (_) => const SettingsScreen(),
        );
      case adminDashboard:
        return MaterialPageRoute<void>(
          settings: routeSettings,
          builder: (_) => const AdminDashboardScreen(),
        );
      default:
        return MaterialPageRoute<void>(
          settings: routeSettings,
          builder: (context) => WelcomeScreen(
            onGetStarted: () => Navigator.of(context).pushReplacementNamed(home),
            onLogin: () => Navigator.of(context).pushNamed(login),
            onRegister: () => Navigator.of(context).pushNamed(register),
          ),
        );
    }
  }
}
