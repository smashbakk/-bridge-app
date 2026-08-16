import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';

/// Severity levels for [AppLogger].
enum LogLevel { debug, info, warning, error }

/// Lightweight logging wrapper.
///
/// In debug builds, logs are printed via `dart:developer` so they show up
/// with proper levels in DevTools. In release builds, [debug]/[info] are
/// no-ops and [warning]/[error] are routed to [onError] so they can be wired
/// up to a crash/analytics backend without touching call sites.
class AppLogger {
  AppLogger._();

  /// Optional hook for forwarding warnings/errors to an external service
  /// (e.g. Crashlytics, Sentry). Set this once during app startup.
  static void Function(String message, Object? error, StackTrace? stackTrace)?
  onError;

  static void debug(String message, {String name = 'BRIDGE'}) {
    if (kDebugMode) {
      developer.log(message, name: name, level: 500);
    }
  }

  static void info(String message, {String name = 'BRIDGE'}) {
    if (kDebugMode) {
      developer.log(message, name: name, level: 800);
    }
  }

  static void warning(String message, {String name = 'BRIDGE'}) {
    if (kDebugMode) {
      developer.log(message, name: name, level: 900);
    }
    onError?.call(message, null, null);
  }

  static void error(
    String message, {
    Object? error,
    StackTrace? stackTrace,
    String name = 'BRIDGE',
  }) {
    if (kDebugMode) {
      developer.log(
        message,
        name: name,
        level: 1000,
        error: error,
        stackTrace: stackTrace,
      );
    }
    onError?.call(message, error, stackTrace);
  }

  /// Logs a named analytics-style event. Kept separate from [info] so it's
  /// easy to grep for and later swap for a real analytics SDK.
  static void analytics(String eventName, [Map<String, Object?>? params]) {
    if (kDebugMode) {
      developer.log('event: $eventName params: $params', name: 'Analytics');
    }
  }
}
