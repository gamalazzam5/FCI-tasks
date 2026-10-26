
import 'package:flutter/material.dart';

class ProfileFab extends StatelessWidget {
  const ProfileFab({
    required this.onPressed,
    super.key,
  });

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      tooltip: 'Edit profile',
      onPressed: onPressed,
      child: const Icon(Icons.edit),
    );
  }
}
