import 'package:flutter/material.dart';

import 'features/profile/presentation/pages/profile_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF130160)),
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: const Color(0xFFE5E5E5),
        useMaterial3: true,
      ),
      home: const ProfilePage(),
    );
  }
}
