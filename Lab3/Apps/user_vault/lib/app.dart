import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

class UserVaultApp extends StatelessWidget {
  const UserVaultApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UserVault',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.teal,
        useMaterial3: false,
      ),
      home: const HomeScreen(),
    );
  }
}
