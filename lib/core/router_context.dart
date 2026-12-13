import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

/// Query string on the current route. go_router does not put this on
/// [BuildContext] itself.
extension SchoolErpRouteContext on BuildContext {
  Map<String, String> get queryParameters =>
      GoRouterState.of(this).uri.queryParameters;
}
