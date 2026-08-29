import 'package:flutter/material.dart';
import 'router/app_router.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class ValueNotifierTheme extends InheritedWidget {
  final ValueNotifier<ThemeMode> themeNotifier;

  const ValueNotifierTheme({
    super.key,
    required this.themeNotifier,
    required super.child,
  });

  static ValueNotifier<ThemeMode> of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<ValueNotifierTheme>()!.themeNotifier;
  }

  @override
  bool updateShouldNotify(covariant ValueNotifierTheme oldWidget) => false;
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final ValueNotifier<ThemeMode> _themeNotifier = ValueNotifier(ThemeMode.light);

  @override
  Widget build(BuildContext context) {
    return ValueNotifierTheme(
      themeNotifier: _themeNotifier,
      child: ValueListenableBuilder<ThemeMode>(
        valueListenable: _themeNotifier,
        builder: (context, currentMode, _) {
          return MaterialApp.router(
            title: 'VibeBoard',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: currentMode,
            routerConfig: appRouter,
          );
        },
      ),
    );
  }
}