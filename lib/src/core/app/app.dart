import 'package:flutter/material.dart';
import 'package:uzum_market_project/src/core/consts/themes/app_themes.dart';
import 'package:uzum_market_project/src/features/home/screens/home_screen.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      themeMode: ThemeMode.light,
      debugShowCheckedModeBanner: false,
      title: "Uzum Market",
      theme: AppThemes.light,
      darkTheme: AppThemes.dark,
      home: HomeScreen(),
    );
  }
}
