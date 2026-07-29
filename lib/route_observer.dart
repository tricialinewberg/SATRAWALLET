import 'package:flutter/material.dart';

/// Exposes the route currently visible at the top of the app while retaining
/// [RouteObserver]'s support for screens that need [RouteAware] callbacks.
class SatraRouteObserver extends RouteObserver<PageRoute<void>> {
  final ValueNotifier<String?> currentRoute = ValueNotifier<String?>(null);
  Route<dynamic>? _topRoute;

  void _update(Route<dynamic>? route) {
    _topRoute = route;
    currentRoute.value = route?.settings.name;
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    _update(route);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);
    if (identical(_topRoute, route)) _update(previousRoute);
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    if (_topRoute == null || identical(_topRoute, oldRoute)) _update(newRoute);
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didRemove(route, previousRoute);
    if (identical(_topRoute, route)) _update(previousRoute);
  }
}

/// Shared observer so screens can react to being covered/uncovered by
/// another route — e.g. [WalletHomeScreen] pausing its ambient NFC
/// listener while another screen (in particular [NfcTransferScreen], which
/// runs its own NFC session) is on top, so only one NFC session is ever
/// active at a time.
final SatraRouteObserver satraRouteObserver = SatraRouteObserver();
