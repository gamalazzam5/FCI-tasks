import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/profile/presentation/views/profile_view.dart';

void main() {
  runApp(const ProfileApp());
}

class ProfileApp extends StatelessWidget {
  const ProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Profile',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const ProfileView(),
    );
  }
}