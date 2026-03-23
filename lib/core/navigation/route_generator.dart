import 'package:flutter/material.dart';
import 'package:my_stocks/core/navigation/no_route_screen.dart';
import 'package:my_stocks/features/watchlist/presentation/screens/edit_watchlist_screen.dart';
import 'package:my_stocks/features/watchlist/presentation/screens/watchlist_screen.dart';
import 'package:my_stocks/core/navigation/app_routes.dart';

class RouteGenerator {
  RouteGenerator._();

  static Route<dynamic> generateRoute(RouteSettings settings) {
    String routeName = settings.name ?? '';
    final Object? arguments = settings.arguments;

    switch (routeName) {
      case AppRoutes.watchlist:
        return _buildRoute(
          settings: settings,
          builder: (context) => const WatchlistScreen(),
        );
      case AppRoutes.watchlistEdit:
        return _buildRoute(
          settings: settings,
          builder: (context) => EditWatchlistScreen(watchlistId: settings.arguments as String),
        );
      default:
        return _buildRoute(
          settings: settings,
          builder: (context) => const NoRouteScreen(),
        );
    }
  }

  static Route<dynamic> _buildRoute({
    required RouteSettings settings,
    required WidgetBuilder builder,
  }) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => builder(context),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
      transitionDuration: const Duration(milliseconds: 300),
      reverseTransitionDuration: const Duration(milliseconds: 300),
    );
  }
}
