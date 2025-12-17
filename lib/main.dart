import 'package:flutter/material.dart';
import 'config/app_config.dart';
import 'screens/home_screen.dart';
import 'config/theme.dart';

void main() {
  runApp(const FrontEndSanae());
}

class FrontEndSanae extends StatelessWidget {
  const FrontEndSanae({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: HomePage(),
    );
  }
}