import 'package:flutter/material.dart';

import '../screens/main_screen.dart';
import '../screens/session_chat_screen.dart';

/// Route names and page builders for the authenticated app.
class MainRoutes {
  MainRoutes._();

  static const String main = '/main';
  static const String sessionChat = '/session-chat';

  static const Set<String> all = {main, sessionChat};

  /// Returns the route for [settings], or null if it isn't a main-app route
  /// (letting [AuthRoutes] or the caller handle it instead).
  ///
  /// Deep-linking note: routes are string-based and registered here so a
  /// future `uni_links`/`app_links` integration can call
  /// `Navigator.pushNamed` with the incoming path without further plumbing.
  static Route<dynamic>? generateRoute(RouteSettings settings) {
    final builder = switch (settings.name) {
      main => (BuildContext _) => const MainScreen(),
      sessionChat => (BuildContext _) => const SessionChatScreen(),
      _ => null,
    };
    if (builder == null) return null;
    return MaterialPageRoute(settings: settings, builder: builder);
  }
}
