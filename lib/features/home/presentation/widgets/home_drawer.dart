import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import 'home_tab.dart';

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({
    required this.selectedTab,
    required this.onSelected,
    required this.onAbout,
    required this.onLogout,
    super.key,
  });

  final HomeTab selectedTab;

  final ValueChanged<HomeTab> onSelected;

  final VoidCallback onAbout;

  final VoidCallback onLogout;

  // Close the drawer before running the item's action
  void _closeThen(BuildContext context, VoidCallback action) {
    Navigator.of(context).pop();

    action();
  }

  Widget _tabTile(
    BuildContext context, {
    required IconData icon,
    required String label,
    required HomeTab tab,
  }) {
    return ListTile(
      leading: Icon(icon),
      title: Text(label),
      selected: selectedTab == tab,
      onTap: () => _closeThen(context, () => onSelected(tab)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: AppColors.primary),
            child: Column(
              crossAxisAlignment: .start,
              mainAxisAlignment: .end,
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.white,
                  child: ClipOval(
                    child: Image.asset(
                      'assets/images/profile_image.png',
                      height: 56,
                      width: 56,
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                const Text(
                  'Menu',
                  style: TextStyle(color: Colors.white, fontSize: 26),
                ),
              ],
            ),
          ),

          _tabTile(
            context,
            icon: Icons.home,
            label: 'Home',
            tab: HomeTab.profile,
          ),

          _tabTile(
            context,
            icon: Icons.photo_library,
            label: 'Gallery',
            tab: HomeTab.gallery,
          ),

          _tabTile(
            context,
            icon: Icons.settings,
            label: 'Settings',
            tab: HomeTab.settings,
          ),

          ListTile(
            leading: const Icon(Icons.info),
            title: const Text('About'),
            onTap: () => _closeThen(context, onAbout),
          ),

          const Divider(),

          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Logout'),
            onTap: () => _closeThen(context, onLogout),
          ),
        ],
      ),
    );
  }
}
