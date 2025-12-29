import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../theme/app_theme.dart';
import '../../providers/auth_provider.dart';
import '../../models/child_model.dart';

class ParentDashboard extends StatelessWidget {
  const ParentDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Children'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => context.push('/parent/add-child'),
            tooltip: 'Add Child',
          ),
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
      body: Consumer<AuthProvider>(
        builder: (context, authProvider, child) {
          final user = authProvider.currentUser;
          return RefreshIndicator(
            onRefresh: () async {
              // Refresh children list
            },
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Welcome, ${user?.name ?? 'Parent'}!',
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Manage your children\'s profiles and track school interest',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.all(16),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        // Mock children data - in real app, fetch from API
                        final mockChildren = _getMockChildren();
                        if (index >= mockChildren.length) return null;
                        
                        final child = mockChildren[index];
                        return _ChildCard(child: child);
                      },
                      childCount: _getMockChildren().length,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/parent/add-child'),
        icon: const Icon(Icons.add),
        label: const Text('Add Child'),
      ),
    );
  }

  List<Child> _getMockChildren() {
    return [
      Child(
        id: '1',
        parentId: 'parent_1',
        firstName: 'Emma',
        lastName: 'Johnson',
        dateOfBirth: DateTime(2015, 5, 15),
        currentClass: 'Grade 3',
        profileType: ProfileType.premium,
        talents: [
          Talent(
            id: 't1',
            category: 'Arts',
            title: 'Painting',
            description: 'Exceptional artistic talent',
            level: 'Advanced',
          ),
        ],
        achievements: [
          Achievement(
            id: 'a1',
            title: 'Art Competition Winner',
            description: 'First place in regional art competition',
            category: 'Competition',
            date: DateTime(2024, 3, 10),
            level: 'Regional',
          ),
        ],
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
    ];
  }
}

class _ChildCard extends StatelessWidget {
  final Child child;

  const _ChildCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () => context.push('/parent/child/${child.id}'),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: child.profileImageUrl != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          child.profileImageUrl!,
                          fit: BoxFit.cover,
                        ),
                      )
                    : const Icon(
                        Icons.person,
                        color: AppTheme.primaryColor,
                        size: 30,
                      ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            child.fullName,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                        ),
                        if (child.profileType == ProfileType.premium)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.accentColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              'Premium',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: AppTheme.accentColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${child.currentClass} • Age ${child.age}',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    if (child.talents.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        children: child.talents.take(2).map((talent) {
                          return Chip(
                            label: Text(talent.title),
                            backgroundColor: AppTheme.secondaryColor.withOpacity(0.1),
                            labelStyle: TextStyle(
                              color: AppTheme.secondaryColor,
                              fontSize: 12,
                            ),
                            padding: EdgeInsets.zero,
                            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            visualDensity: VisualDensity.compact,
                          );
                        }).toList(),
                      ),
                    ],
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: AppTheme.textTertiary),
            ],
          ),
        ),
      ),
    );
  }
}

