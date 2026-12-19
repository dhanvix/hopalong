import 'dart:ui';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/milkar_shell.dart';
import 'theme/milkar_theme.dart';

/// Enables mouse drag, trackpad, and touch scrolling cleanly in Chrome & mobile.
class _HopAlongScrollBehavior extends MaterialScrollBehavior {
  const _HopAlongScrollBehavior();

  @override
  Set<PointerDeviceKind> get dragDevices => const {
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse,
    PointerDeviceKind.trackpad,
    PointerDeviceKind.stylus,
  };
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const MilkarApp());
}

class MilkarApp extends StatelessWidget {
  const MilkarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HopAlong',
      debugShowCheckedModeBanner: false,
      scrollBehavior: const _HopAlongScrollBehavior(),
      theme: MilkarTheme.light,
      themeMode: ThemeMode.light,
      home: const MilkarShell(),
    );
  }
}
