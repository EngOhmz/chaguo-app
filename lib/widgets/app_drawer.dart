import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/auth_provider.dart';
import '../models/user_model.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final user = authProvider.currentUser;

    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            accountName: Text(user?.name ?? 'User'),
            accountEmail: Text(user?.email ?? ''),
            currentAccountPicture: CircleAvatar(
              backgroundColor: AppTheme.primaryColor.withValues(alpha: 0.1),
              child: user?.profileImageUrl != null
                  ? ClipOval(
                      child: Image.network(
                        user!.profileImageUrl!,
                        fit: BoxFit.cover,
                      ),
                    )
                  : Icon(
                      Icons.person,
                      color: AppTheme.primaryColor,
                    ),
            ),
            decoration: BoxDecoration(
              color: AppTheme.primaryColor,
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                if (user?.role == UserRole.parent) ...[
                  _DrawerTile(
                    icon: Icons.family_restroom,
                    title: 'My Children',
                    onTap: () {
                      Navigator.pop(context);
                      context.go('/parent/dashboard');
                    },
                  ),
                  _DrawerTile(
                    icon: Icons.add,
                    title: 'Add Child',
                    onTap: () {
                      Navigator.pop(context);
                      context.push('/parent/add-child');
                    },
                  ),
                ],
                if (user?.role == UserRole.school) ...[
                  _DrawerTile(
                    icon: Icons.search,
                    title: 'Search Students',
                    onTap: () {
                      Navigator.pop(context);
                      context.push('/school/search');
                    },
                  ),
                  _DrawerTile(
                    icon: Icons.favorite,
                    title: 'My Interests',
                    onTap: () {
                      Navigator.pop(context);
                      // Navigate to interests
                    },
                  ),
                ],
                if (user?.role == UserRole.admin) ...[
                  _DrawerTile(
                    icon: Icons.verified_user,
                    title: 'School Verifications',
                    onTap: () {
                      Navigator.pop(context);
                      context.push('/admin/verification');
                    },
                  ),
                  _DrawerTile(
                    icon: Icons.attach_money,
                    title: 'Commissions',
                    onTap: () {
                      Navigator.pop(context);
                      context.push('/admin/commissions');
                    },
                  ),
                ],
                const Divider(),
                _DrawerTile(
                  icon: Icons.notifications_outlined,
                  title: 'Notifications',
                  badge: '3',
                  onTap: () {
                    Navigator.pop(context);
                    context.push('/notifications');
                  },
                ),
                _DrawerTile(
                  icon: Icons.settings_outlined,
                  title: 'Settings',
                  onTap: () {
                    Navigator.pop(context);
                    context.push('/settings');
                  },
                ),
                const Divider(),
                _DrawerTile(
                  icon: Icons.help_outline,
                  title: 'Help & Support',
                  onTap: () {
                    Navigator.pop(context);
                    // Navigate to help
                  },
                ),
                _DrawerTile(
                  icon: Icons.info_outline,
                  title: 'About',
                  onTap: () {
                    Navigator.pop(context);
                    // Show about dialog
                  },
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.logout, color: AppTheme.errorColor),
            title: const Text(
              'Logout',
              style: TextStyle(color: AppTheme.errorColor),
            ),
            onTap: () async {
              Navigator.pop(context);
              await authProvider.logout();
              if (context.mounted) {
                context.go('/role-selection');
              }
            },
          ),
        ],
      ),
    );
  }
}

class _DrawerTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? badge;
  final VoidCallback onTap;

  const _DrawerTile({
    required this.icon,
    required this.title,
    this.badge,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: badge != null
          ? Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                badge!,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            )
          : null,
      onTap: onTap,
    );
  }
}

