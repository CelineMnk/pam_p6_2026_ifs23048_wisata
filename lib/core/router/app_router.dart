import 'package:flutter/material.dart';

import '../../features/home/home_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/wisata/wisata_screen.dart';
import '../constants/route_constants.dart';

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteConstants.home:
        return MaterialPageRoute(
          builder: (_) => const HomeScreen(),
        );

      case RouteConstants.wisata:
        return MaterialPageRoute(
          builder: (_) => const WisataScreen(),
        );

      case RouteConstants.profile:
        return MaterialPageRoute(
          builder: (_) => const ProfileScreen(),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text('Page not found'),
            ),
          ),
        );
    }
  }
}