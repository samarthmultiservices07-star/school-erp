import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_erp/app.dart';
import 'package:school_erp/bootstrap.dart';
import 'package:school_erp/core/providers/app_providers.dart';

Future<void> main() async {
  // Install the two error handlers BEFORE any code that can throw.
  FlutterError.onError = _onFlutterError;
  PlatformDispatcher.instance.onError = _onPlatformError;
  // No runZonedGuarded (exactly two error handlers only).

  WidgetsFlutterBinding.ensureInitialized();
  final database = await bootstrap();

  runApp(
    ProviderScope(
      overrides: databaseOverrides(database),
      child: const SchoolErpApp(),
    ),
  );
}

void _onFlutterError(FlutterErrorDetails details) {
  if (kDebugMode) {
    debugPrint('FlutterError: ${details.exception}');
    debugPrint('${details.stack}');
  }
}

bool _onPlatformError(Object error, StackTrace stack) {
  // Recoverable failures surface as values; only bugs reach here.
  final message = error.toString();
  if (kDebugMode) {
    debugPrint('PlatformDispatcher error: $message');
    debugPrint('$stack');
  }
  return true;
}
