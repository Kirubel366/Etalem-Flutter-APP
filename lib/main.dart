import 'package:flutter/material.dart';
import 'flow_controller.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const EtalemApp());
}

class EtalemApp extends StatelessWidget {
  const EtalemApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Etalem',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: const EtalemFlow(),
    );
  }
}
