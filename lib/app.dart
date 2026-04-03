import 'package:flutter/material.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/constants/route_constants.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Wisata Review',
      theme: AppTheme.lightTheme,
      initialRoute: RouteConstants.home,
      onGenerateRoute: AppRouter.onGenerateRoute,
    );
  }
}