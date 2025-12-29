import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/school_model.dart';

class SchoolVerificationScreen extends StatelessWidget {
  const SchoolVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('School Verifications'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _getPendingSchools().length,
        itemBuilder: (context, index) {
          final school = _getPendingSchools()[index];
          return _SchoolVerificationCard(school: school);
        },
      ),
    );
  }

  List<School> _getPendingSchools() {
    return [
      School(
        id: 'school_1',
        userId: 'user_1',
        name: 'ABC Academy',
        address: '123 Main Street',
        city: 'Nairobi',
        country: 'Kenya',
        verificationStatus: SchoolVerificationStatus.pending,
        registrationNumber: 'REG-12345',
        registrationDocuments: ['doc1.pdf', 'doc2.pdf'],
        accreditationDocuments: ['acc1.pdf'],
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
      ),
      School(
        id: 'school_2',
        userId: 'user_2',
        name: 'XYZ School',
        address: '456 Education Road',
        city: 'Mombasa',
        country: 'Kenya',
        verificationStatus: SchoolVerificationStatus.pending,
        registrationNumber: 'REG-67890',
        registrationDocuments: ['doc1.pdf'],
        accreditationDocuments: ['acc1.pdf', 'acc2.pdf'],
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
      ),
    ];
  }
}

class _SchoolVerificationCard extends StatelessWidget {
  final School school;

  const _SchoolVerificationCard({required this.school});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        school.name,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${school.city}, ${school.country}',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppTheme.warningColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    'Pending',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppTheme.warningColor,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            _InfoRow(label: 'Registration Number', value: school.registrationNumber ?? 'N/A'),
            const SizedBox(height: 8),
            _InfoRow(label: 'Address', value: school.address),
            const SizedBox(height: 16),
            if (school.registrationDocuments != null && school.registrationDocuments!.isNotEmpty) ...[
              Text(
                'Registration Documents',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              ...school.registrationDocuments!.map((doc) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Row(
                      children: [
                        const Icon(Icons.description, size: 16, color: AppTheme.textSecondary),
                        const SizedBox(width: 8),
                        Expanded(child: Text(doc)),
                        TextButton(
                          onPressed: () {
                            // View document
                          },
                          child: const Text('View'),
                        ),
                      ],
                    ),
                  )),
              const SizedBox(height: 12),
            ],
            if (school.accreditationDocuments != null && school.accreditationDocuments!.isNotEmpty) ...[
              Text(
                'Accreditation Documents',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              ...school.accreditationDocuments!.map((doc) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Row(
                      children: [
                        const Icon(Icons.description, size: 16, color: AppTheme.textSecondary),
                        const SizedBox(width: 8),
                        Expanded(child: Text(doc)),
                        TextButton(
                          onPressed: () {
                            // View document
                          },
                          child: const Text('View'),
                        ),
                      ],
                    ),
                  )),
              const SizedBox(height: 16),
            ],
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => _handleReject(context, school),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppTheme.errorColor,
                      side: const BorderSide(color: AppTheme.errorColor),
                    ),
                    child: const Text('Reject'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _handleApprove(context, school),
                    child: const Text('Approve'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _handleApprove(BuildContext context, School school) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Approve School'),
        content: Text('Are you sure you want to approve ${school.name}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${school.name} has been verified'),
                  backgroundColor: AppTheme.verifiedColor,
                ),
              );
            },
            child: const Text('Approve'),
          ),
        ],
      ),
    );
  }

  void _handleReject(BuildContext context, School school) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reject School'),
        content: Text('Are you sure you want to reject ${school.name}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${school.name} has been rejected'),
                  backgroundColor: AppTheme.errorColor,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.errorColor,
            ),
            child: const Text('Reject'),
          ),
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
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 120,
          child: Text(
            label,
            style: const TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 14,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }
}


