import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app.dart';
import 'core/services/auth_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Ensure guest auth token is ready before app renders
  await AuthService.ensureAuth();
  runApp(const ProviderScope(child: ZennyApp()));
}
