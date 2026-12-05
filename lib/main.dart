import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'shared/widgets/main_navigation_shell.dart';

void main() {
  runApp(const CyberPathApp());
}

class CyberPathApp extends StatelessWidget {
  const CyberPathApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CyberPath',
      theme: AppTheme.dark,
      debugShowCheckedModeBanner: false,
      home: const MainNavigationShell(),
    );
  }
}
