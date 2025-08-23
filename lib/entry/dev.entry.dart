import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../main.dart' as main_app;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load development environment
  await dotenv.load(fileName: '.env.dev');

  runApp(const ProviderScope(child: main_app.MyApp()));
}
