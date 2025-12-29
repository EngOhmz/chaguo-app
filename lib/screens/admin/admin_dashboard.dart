import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../theme/app_theme.dart';
import '../../providers/auth_provider.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await Provider.of<AuthProvider>(context, listen: false).logout();
              if (context.mounted) {
                context.go('/role-selection');
              }
            },
            tooltip: 'Logout',
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Platform Overview',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Manage verifications, commissions, and platform operations',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ),
          // Stats Grid
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _StatCard(
                          title: 'Pending Verifications',
                          value: '5',
                          icon: Icons.pending_actions,
                          color: AppTheme.warningColor,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _StatCard(
                          title: 'Verified Schools',
                          value: '24',
                          icon: Icons.verified,
                          color: AppTheme.verifiedColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _StatCard(
                          title: 'Active Commissions',
                          value: '8',
                          icon: Icons.attach_money,
                          color: AppTheme.primaryColor,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _StatCard(
                          title: 'Total Revenue',
                          value: '\$12.5K',
                          icon: Icons.trending_up,
                          color: AppTheme.secondaryColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          // Quick Actions
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Quick Actions',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.verified_user, color: AppTheme.primaryColor),
                      title: const Text('School Verifications'),
                      subtitle: const Text('Review and verify school registrations'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => context.push('/admin/verification'),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.attach_money, color: AppTheme.secondaryColor),
                      title: const Text('Commission Management'),
                      subtitle: const Text('Track and manage commissions'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => context.push('/admin/commissions'),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.message, color: AppTheme.accentColor),
                      title: const Text('Communication Mediation'),
                      subtitle: const Text('Manage parent-school communications'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        // Navigate to communication screen
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Recent Activity
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Recent Activity',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  ..._getRecentActivity().map((activity) => Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          leading: Icon(activity.icon, color: activity.color),
                          title: Text(activity.title),
                          subtitle: Text(activity.subtitle),
                          trailing: Text(
                            activity.time,
                            style: const TextStyle(fontSize: 12, color: AppTheme.textTertiary),
                          ),
                        ),
                      )),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<_ActivityItem> _getRecentActivity() {
    return [
      _ActivityItem(
        icon: Icons.verified,
        title: 'School Verified',
        subtitle: 'Elite Academy has been verified',
        time: '2 hours ago',
        color: AppTheme.verifiedColor,
      ),
      _ActivityItem(
        icon: Icons.attach_money,
        title: 'Commission Paid',
        subtitle: 'Commission for Emma Johnson placement',
        time: '5 hours ago',
        color: AppTheme.secondaryColor,
      ),
      _ActivityItem(
        icon: Icons.pending_actions,
        title: 'Verification Pending',
        subtitle: 'New school registration: ABC School',
        time: '1 day ago',
        color: AppTheme.warningColor,
      ),
    ];
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 12),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: color,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

class _ActivityItem {
  final IconData icon;
  final String title;
  final String subtitle;
  final String time;
  final Color color;

  _ActivityItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.time,
    required this.color,
  });
}

