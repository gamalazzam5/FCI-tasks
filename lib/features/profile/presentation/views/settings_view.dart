
import 'package:flutter/material.dart';

import '../widgets/common/placeholder_page.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderPage(
      icon: Icons.settings_outlined,
      title: 'Settings',
      description: 'Profile preferences will appear here.',
    );
  }
}
