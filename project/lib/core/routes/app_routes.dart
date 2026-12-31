import 'package:flutter/material.dart';
import '../../features/auth/presentation/screens/auth_gate.dart';
import '../../features/auth/presentation/screens/register_screen.dart';

class AppRoutes {
  AppRoutes._();

  static const String login = '/login';
  static const String register = '/register';

  static Map<String, WidgetBuilder> get routes => {
       login: (_) => const AuthGate(),
        register: (_) => const RegisterScreen(),
      };
}
