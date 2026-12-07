import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class AppRoutes {
  AppRoutes._();
  static const String home = '/';
  static const String settings = '/settings';
}

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.home,
  routes: [
    GoRoute(
      path: AppRoutes.home,
      name: 'خانه',
      builder: (context, state) => Scaffold(
        floatingActionButton: FloatingActionButton(onPressed: () => print('object')),
        appBar: AppBar(title: Text('data')),
        body: Center(child: Text('home page')),
      ),
    ),

    GoRoute(
      path: AppRoutes.settings,
      name: 'تنظیمات',
      builder: (context, state) => Scaffold(body: Center(child: Text('settings page'))),
    ),
  ],
);
