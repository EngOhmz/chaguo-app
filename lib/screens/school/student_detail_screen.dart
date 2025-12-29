import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/child_model.dart';

class StudentDetailScreen extends StatelessWidget {
  final String studentId;

  const StudentDetailScreen({super.key, required this.studentId});

  @override
  Widget build(BuildContext context) {
    // Mock student data
    final student = _getMockStudent();

    return Scaffold(
      appBar: AppBar(
        title: Text(student.fullName),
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
                    child: student.profileImageUrl != null
                        ? ClipOval(
                            child: Image.network(
                              student.profileImageUrl!,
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
                    student.fullName,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${student.currentClass} • Age ${student.age}',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  if (student.profileType == ProfileType.premium) ...[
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
                        'Premium Assessed Profile',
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
            // Profile Details
            if (student.academicPerformance != null)
              _DetailSection(
                title: 'Academic Performance',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (student.academicPerformance!.overallGPA != null)
                      _InfoRow(
                        label: 'Overall GPA',
                        value: student.academicPerformance!.overallGPA!.toStringAsFixed(2),
                      ),
                    if (student.academicPerformance!.subjectScores.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      const Text(
                        'Subject Scores',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      ...student.academicPerformance!.subjectScores.entries.map(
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
                ),
              ),
            if (student.talents.isNotEmpty)
              _DetailSection(
                title: 'Talents',
                child: Column(
                  children: student.talents.map((talent) {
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
            if (student.achievements.isNotEmpty)
              _DetailSection(
                title: 'Achievements',
                child: Column(
                  children: student.achievements.map((achievement) {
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
            // Action Button
            Padding(
              padding: const EdgeInsets.all(16),
              child: ElevatedButton.icon(
                onPressed: () => _showInterestDialog(context, student),
                icon: const Icon(Icons.favorite),
                label: const Text('Express Interest'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showInterestDialog(BuildContext context, Child student) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Express Interest'),
        content: const Text(
          'Your interest request will be sent to the admin for mediation. The parent will be contacted through ScholarLinks only.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Interest request submitted successfully'),
                  backgroundColor: AppTheme.secondaryColor,
                ),
              );
            },
            child: const Text('Submit'),
          ),
        ],
      ),
    );
  }

  Child _getMockStudent() {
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

class _DetailSection extends StatelessWidget {
  final String title;
  final Widget child;

  const _DetailSection({required this.title, required this.child});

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

