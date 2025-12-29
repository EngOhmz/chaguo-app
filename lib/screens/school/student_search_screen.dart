import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../theme/app_theme.dart';
import '../../models/child_model.dart';

class StudentSearchScreen extends StatefulWidget {
  const StudentSearchScreen({super.key});

  @override
  State<StudentSearchScreen> createState() => _StudentSearchScreenState();
}

class _StudentSearchScreenState extends State<StudentSearchScreen> {
  final _searchController = TextEditingController();
  String _selectedGrade = 'All';
  String _selectedTalent = 'All';
  bool _premiumOnly = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Students'),
      ),
      body: Column(
        children: [
          // Search and Filters
          Container(
            padding: const EdgeInsets.all(16),
            color: AppTheme.surfaceColor,
            child: Column(
              children: [
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search by name, talent, or achievement...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchController.clear();
                              setState(() {});
                            },
                          )
                        : null,
                  ),
                  onChanged: (value) => setState(() {}),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: _selectedGrade,
                        decoration: const InputDecoration(
                          labelText: 'Grade',
                          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        ),
                        items: ['All', 'Grade 1', 'Grade 2', 'Grade 3', 'Grade 4', 'Grade 5']
                            .map((grade) => DropdownMenuItem(
                                  value: grade,
                                  child: Text(grade),
                                ))
                            .toList(),
                        onChanged: (value) {
                          setState(() {
                            _selectedGrade = value ?? 'All';
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: _selectedTalent,
                        decoration: const InputDecoration(
                          labelText: 'Talent',
                          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        ),
                        items: ['All', 'Arts', 'Sports', 'Music', 'STEM', 'Leadership']
                            .map((talent) => DropdownMenuItem(
                                  value: talent,
                                  child: Text(talent),
                                ))
                            .toList(),
                        onChanged: (value) {
                          setState(() {
                            _selectedTalent = value ?? 'All';
                          });
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                CheckboxListTile(
                  title: const Text('Premium Profiles Only'),
                  value: _premiumOnly,
                  onChanged: (value) {
                    setState(() {
                      _premiumOnly = value ?? false;
                    });
                  },
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                ),
              ],
            ),
          ),
          // Results
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _getFilteredStudents().length,
              itemBuilder: (context, index) {
                final student = _getFilteredStudents()[index];
                return _StudentCard(student: student);
              },
            ),
          ),
        ],
      ),
    );
  }

  List<Child> _getFilteredStudents() {
    // Mock students - in real app, fetch from API with filters
    return _getMockStudents().where((student) {
      if (_premiumOnly && student.profileType != ProfileType.premium) {
        return false;
      }
      if (_selectedGrade != 'All' && student.currentClass != _selectedGrade) {
        return false;
      }
      if (_selectedTalent != 'All' &&
          !student.talents.any((t) => t.category == _selectedTalent)) {
        return false;
      }
      if (_searchController.text.isNotEmpty) {
        final query = _searchController.text.toLowerCase();
        return student.fullName.toLowerCase().contains(query) ||
            student.talents.any((t) => t.title.toLowerCase().contains(query));
      }
      return true;
    }).toList();
  }

  List<Child> _getMockStudents() {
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
      Child(
        id: '2',
        parentId: 'parent_2',
        firstName: 'Michael',
        lastName: 'Chen',
        dateOfBirth: DateTime(2014, 8, 20),
        currentClass: 'Grade 4',
        profileType: ProfileType.basic,
        talents: [
          Talent(
            id: 't2',
            category: 'STEM',
            title: 'Mathematics',
            description: 'Outstanding math skills',
            level: 'Advanced',
          ),
        ],
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
    ];
  }
}

class _StudentCard extends StatelessWidget {
  final Child student;

  const _StudentCard({required this.student});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () => context.push('/school/student/${student.id}'),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: student.profileImageUrl != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(
                              student.profileImageUrl!,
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
                                student.fullName,
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                            ),
                            if (student.profileType == ProfileType.premium)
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
                          '${student.currentClass} • Age ${student.age}',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              if (student.talents.isNotEmpty) ...[
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  children: student.talents.take(3).map((talent) {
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
              if (student.academicPerformance?.overallGPA != null) ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(Icons.star, color: AppTheme.accentColor, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      'GPA: ${student.academicPerformance!.overallGPA!.toStringAsFixed(1)}',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

