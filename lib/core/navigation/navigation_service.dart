import 'package:flutter/material.dart';

class NavigationService {
  NavigationService._();

  static final NavigationService _instance = NavigationService._();
  static NavigationService get instance => _instance;

  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  NavigatorState? get navigator => navigatorKey.currentState;

  bool get isReady => navigatorKey.currentState != null;

  Future<dynamic>? navigateTo(String routeName, {Object? arguments}) {
    if(!isReady) return null;
    return navigator?.pushNamed(routeName, arguments: arguments);
  }

  Future<dynamic>? navigateToAndClearStack(String routeName, {Object? arguments}) {
    if(!isReady) return null;
    return navigator?.pushNamedAndRemoveUntil(routeName, (route) => false, arguments: arguments);
  }

  Future<dynamic>? navigateToAndClearUntil(String routeName, {required RoutePredicate predicate, Object? arguments}) {
    if(!isReady) return null;
    return navigator?.pushNamedAndRemoveUntil(routeName, predicate, arguments: arguments);
  }

  void pop<T>([T? result]){
    if(!isReady) return;
    return navigator?.pop<T>(result);
  }

  bool canPop() {
    if(!isReady) return false;
    return navigator?.canPop() ?? false;
  }

  void popUntil(RoutePredicate predicate) {
    if(!isReady) return;
    return navigator?.popUntil(predicate);
  }
}