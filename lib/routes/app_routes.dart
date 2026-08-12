import 'package:flutter/material.dart';

import '../app/shell/app_shell.dart';
import '../features/compliments/compliment_ideas_screen.dart';
import '../features/conversation/conversation_screen.dart';
import '../features/notifications/notifications_screen.dart';
import '../features/profile/profile_screen.dart';

abstract final class AppRoutes {
  static const home = '/';
  static const profile = '/profile';
  static const complimentIdeas = '/compliment-ideas';
  static const conversation = '/conversation';
  static const notifications = '/notifications';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final page = switch (settings.name) {
      home => const AppShell(),
      profile => const ProfileScreen(),
      complimentIdeas => const ComplimentIdeasScreen(),
      conversation => const ConversationScreen(),
      notifications => const NotificationsScreen(),
      _ => const AppShell(),
    };
    return MaterialPageRoute<void>(builder: (_) => page, settings: settings);
  }
}
