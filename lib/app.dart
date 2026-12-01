import 'package:flutter/material.dart';

import 'ui/core/themes/theme.dart';

/// Mnemorium.
///
/// The theme layer is in place; this is a placeholder home screen until the
/// real feature screens are built.
class MnemoriumApp extends StatelessWidget {
  const MnemoriumApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mnemorium',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
      home: const Scaffold(body: Center(child: Text('Hello, world!'))),
    );
  }
}
