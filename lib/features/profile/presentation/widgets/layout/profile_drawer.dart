
import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../common/profile_tab.dart';

class ProfileDrawer extends StatelessWidget {
  const ProfileDrawer({
    required this.selectedTab,
    required this.onSelected,
    required this.onAbout,
    super.key,
  });

  final ProfileTab selectedTab;

  final ValueChanged<ProfileTab> onSelected;

  final VoidCallback onAbout;

  void _select(
      BuildContext context,
      ProfileTab tab,
      ) {
    Navigator.of(context).pop();

    onSelected(tab);
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              color: AppColors.primary,
            ),
            child: Column(
              crossAxisAlignment: .start,
              mainAxisAlignment: .end,
              children: [
                CircleAvatar(
                  radius: 28,
                  
                  backgroundColor: Colors.white,
                  child: ClipOval(
                    child: Image.asset('assets/images/profile_image.png',
                    height: 56,width: 56,),
                  )
                ),

                 const SizedBox(height: 12),

                 const Text(
                  'Menu',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                  ),
                ),
              ],
            ),
          ),

          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Home'),
            selected: selectedTab == ProfileTab.profile,
            onTap: () {
              _select(context, ProfileTab.profile);
            },
          ),

          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Settings'),
            selected: selectedTab == ProfileTab.settings,
            onTap: () {
              _select(context, ProfileTab.settings);
            },
          ),

          ListTile(
            leading: const Icon(Icons.info),
            title: const Text('About'),
            onTap: () {
              Navigator.of(context).pop();

              onAbout();
            },
          ),
        ],
      ),
    );
  }
}
