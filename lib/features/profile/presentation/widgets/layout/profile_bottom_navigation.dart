
import 'package:flutter/material.dart';

import '../common/profile_tab.dart';

class ProfileBottomNavigation extends StatelessWidget {
  const ProfileBottomNavigation({
    required this.currentTab,
    required this.onTabSelected,
    super.key,
  });

  final ProfileTab currentTab;

  final ValueChanged<ProfileTab> onTabSelected;

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentTab.index,
      onTap: (index) {
        onTabSelected(ProfileTab.values[index]);
      },
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Profile',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.photo_library),
          label: 'Gallery',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.settings),
          label: 'Settings',
        ),
      ],
    );
  }
}
