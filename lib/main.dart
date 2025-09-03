import 'package:flutter/material.dart';
import 'package:nacture2/features/auth/view/splash.dart';

void main() {
  runApp(NectarApp());
}

class NectarApp extends StatelessWidget {
  const NectarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
     home: Splash(),
    );
  }
}