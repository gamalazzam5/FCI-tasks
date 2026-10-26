
import 'package:flutter/material.dart';

class ProfileSocialButtons extends StatelessWidget {
  const ProfileSocialButtons({
    required this.onAction,
    super.key,
  });

  final ValueChanged<String> onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .center,
      children: [
        IconButton(
          tooltip: 'Facebook',
          onPressed: () => onAction('Facebook'),
          icon: const Icon(Icons.facebook),
          color: Colors.white,
        ),

        const SizedBox(width: 8),

        IconButton(
          tooltip: 'Email',
          onPressed: () => onAction('Email'),
          icon: const Icon(Icons.email),
          color: Colors.white,
        ),

        const SizedBox(width: 8),

        IconButton(
          tooltip: 'Phone',
          onPressed: () => onAction('Phone'),
          icon: const Icon(Icons.phone),
          color: Colors.white,
        ),
      ],
    );
  }
}
