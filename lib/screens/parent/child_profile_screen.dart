import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/child_model.dart';

class ChildProfileScreen extends StatelessWidget {
  final String childId;

  const ChildProfileScreen({super.key, required this.childId});

  @override
  Widget build(BuildContext context) {
    // Mock child data - in real app, fetch from API
    final child = _getMockChild();

    return Scaffold(
      appBar: AppBar(
        title: Text(child.fullName),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              // Navigate to edit screen
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Profile Header
            Container(
              padding: const EdgeInsets.all(24),
              color: AppTheme.primaryColor.withOpacity(0.05),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: AppTheme.primaryColor.withOpacity(0.1),
                    child: child.profileImageUrl != null
                        ? ClipOval(
                            child: Image.network(
                              child.profileImageUrl!,
                              fit: BoxFit.cover,
                              width: 100,
                              height: 100,
                            ),
                          )
                        : const Icon(
                            Icons.person,
                            size: 50,
                            color: AppTheme.primaryColor,
                          ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    child.fullName,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${child.currentClass} • Age ${child.age}',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  if (child.profileType == ProfileType.premium) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.accentColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'Premium Profile',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            // Profile Sections
            _ProfileSection(
              title: 'Academic Performance',
              child: child.academicPerformance != null
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (child.academicPerformance!.overallGPA != null)
                          _InfoRow(
                            label: 'Overall GPA',
                            value: child.academicPerformance!.overallGPA!.toStringAsFixed(2),
                          ),
                        if (child.academicPerformance!.subjectScores.isNotEmpty) ...[
                          const SizedBox(height: 12),
                          const Text(
                            'Subject Scores',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 8),
                          ...child.academicPerformance!.subjectScores.entries.map(
                            (entry) => Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(entry.key),
                                  Text(
                                    entry.value.toStringAsFixed(1),
                                    style: const TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ],
                    )
                  : const Text('No academic data available'),
            ),
            if (child.talents.isNotEmpty)
              _ProfileSection(
                title: 'Talents',
                child: Column(
                  children: child.talents.map((talent) {
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        leading: const Icon(Icons.star, color: AppTheme.accentColor),
                        title: Text(talent.title),
                        subtitle: Text(talent.description),
                        trailing: talent.level != null
                            ? Chip(
                                label: Text(talent.level!),
                                backgroundColor: AppTheme.secondaryColor.withOpacity(0.1),
                              )
                            : null,
                      ),
                    );
                  }).toList(),
                ),
              ),
            if (child.achievements.isNotEmpty)
              _ProfileSection(
                title: 'Achievements',
                child: Column(
                  children: child.achievements.map((achievement) {
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        leading: const Icon(Icons.emoji_events, color: AppTheme.accentColor),
                        title: Text(achievement.title),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(achievement.description),
                            if (achievement.level != null)
                              Text(
                                achievement.level!,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppTheme.textSecondary,
                                ),
                              ),
                          ],
                        ),
                        trailing: Text(
                          '${achievement.date.day}/${achievement.date.month}/${achievement.date.year}',
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            // Assessment Section
            _ProfileSection(
              title: 'Assessments',
              child: Column(
                children: [
                  _AssessmentCard(
                    title: 'Talent Assessment',
                    isCompleted: child.talentAssessment != null,
                    onTap: () {
                      // Navigate to assessment purchase/view
                    },
                  ),
                  const SizedBox(height: 12),
                  _AssessmentCard(
                    title: 'Academic Assessment',
                    isCompleted: child.academicAssessment != null,
                    onTap: () {
                      // Navigate to assessment purchase/view
                    },
                  ),
                  const SizedBox(height: 12),
                  _AssessmentCard(
                    title: 'Professional CV',
                    isCompleted: child.professionalCV != null,
                    onTap: () {
                      // Navigate to CV creation/view
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Child _getMockChild() {
    return Child(
      id: '1',
      parentId: 'parent_1',
      firstName: 'Emma',
      lastName: 'Johnson',
      dateOfBirth: DateTime(2015, 5, 15),
      currentClass: 'Grade 3',
      profileType: ProfileType.premium,
      academicPerformance: AcademicPerformance(
        overallGPA: 4.5,
        subjectScores: {
          'Mathematics': 4.8,
          'Science': 4.6,
          'English': 4.7,
          'Arts': 5.0,
        },
      ),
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
    );
  }
}

class _ProfileSection extends StatelessWidget {
  final String title;
  final Widget child;

  const _ProfileSection({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppTheme.textSecondary)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

class _AssessmentCard extends StatelessWidget {
  final String title;
  final bool isCompleted;
  final VoidCallback onTap;

  const _AssessmentCard({
    required this.title,
    required this.isCompleted,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(
          isCompleted ? Icons.check_circle : Icons.radio_button_unchecked,
          color: isCompleted ? AppTheme.secondaryColor : AppTheme.textTertiary,
        ),
        title: Text(title),
        trailing: isCompleted
            ? const Chip(
                label: Text('Completed'),
                backgroundColor: AppTheme.secondaryColor,
                labelStyle: TextStyle(color: Colors.white, fontSize: 12),
              )
            : const Text('Purchase', style: TextStyle(color: AppTheme.primaryColor)),
        onTap: onTap,
      ),
    );
  }
}

