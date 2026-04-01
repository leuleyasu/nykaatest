import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/home/presentation/pages/home_page.dart';

void main() {
  runApp(const NykaaUiApp());
}

class NykaaUiApp extends StatelessWidget {
  const NykaaUiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Nykaa UI',
      theme: AppTheme.light(),
      home: const HomePage(),
    );
  }
}
