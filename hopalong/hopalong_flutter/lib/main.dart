// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/milkar_shell.dart';
import 'theme/milkar_theme.dart';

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
      theme: MilkarTheme.light,
      themeMode: ThemeMode.light,
      home: const MilkarShell(),
    );
  }
}
