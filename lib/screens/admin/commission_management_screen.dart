import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/commission_model.dart';
import '../../constants/app_constants.dart';

class CommissionManagementScreen extends StatelessWidget {
  const CommissionManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Commission Management'),
      ),
      body: Column(
        children: [
          // Summary Card
          Container(
            padding: const EdgeInsets.all(16),
            color: AppTheme.primaryColor.withOpacity(0.05),
            child: Row(
              children: [
                Expanded(
                  child: _SummaryItem(
                    label: 'Total Commissions',
                    value: '\$25,450',
                    color: AppTheme.primaryColor,
                  ),
                ),
                Container(
                  width: 1,
                  height: 40,
                  color: AppTheme.borderColor,
                ),
                Expanded(
                  child: _SummaryItem(
                    label: 'Pending',
                    value: '\$8,200',
                    color: AppTheme.warningColor,
                  ),
                ),
                Container(
                  width: 1,
                  height: 40,
                  color: AppTheme.borderColor,
                ),
                Expanded(
                  child: _SummaryItem(
                    label: 'Paid',
                    value: '\$17,250',
                    color: AppTheme.verifiedColor,
                  ),
                ),
              ],
            ),
          ),
          // Commission List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _getCommissions().length,
              itemBuilder: (context, index) {
                final commission = _getCommissions()[index];
                return _CommissionCard(commission: commission);
              },
            ),
          ),
        ],
      ),
    );
  }

  List<Commission> _getCommissions() {
    return [
      Commission(
        id: 'comm_1',
        studentInterestRequestId: 'req_1',
        schoolId: 'school_1',
        childId: 'child_1',
        parentId: 'parent_1',
        annualTuitionFee: 50000,
        commissionAmount: 7500,
        status: CommissionStatus.paid,
        createdAt: DateTime.now().subtract(const Duration(days: 10)),
        paidAt: DateTime.now().subtract(const Duration(days: 5)),
        invoiceNumber: 'INV-2024-001',
        paymentReference: 'PAY-REF-001',
      ),
      Commission(
        id: 'comm_2',
        studentInterestRequestId: 'req_2',
        schoolId: 'school_2',
        childId: 'child_2',
        parentId: 'parent_2',
        annualTuitionFee: 45000,
        commissionAmount: 6750,
        status: CommissionStatus.invoiced,
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
        invoicedAt: DateTime.now().subtract(const Duration(days: 2)),
        invoiceNumber: 'INV-2024-002',
      ),
      Commission(
        id: 'comm_3',
        studentInterestRequestId: 'req_3',
        schoolId: 'school_3',
        childId: 'child_3',
        parentId: 'parent_3',
        annualTuitionFee: 60000,
        commissionAmount: 9000,
        status: CommissionStatus.pending,
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
      ),
    ];
  }
}

class _SummaryItem extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _SummaryItem({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        children: [
          Text(
            value,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _CommissionCard extends StatelessWidget {
  final Commission commission;

  const _CommissionCard({required this.commission});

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
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Commission #${commission.id.substring(0, 8)}',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                _StatusChip(status: commission.status),
              ],
            ),
            const SizedBox(height: 16),
            _InfoRow(
              label: 'Annual Tuition',
              value: '\$${commission.annualTuitionFee.toStringAsFixed(0)}',
            ),
            const SizedBox(height: 8),
            _InfoRow(
              label: 'Commission (${(AppConstants.commissionRate * 100).toInt()}%)',
              value: '\$${commission.commissionAmount.toStringAsFixed(2)}',
            ),
            if (commission.invoiceNumber != null) ...[
              const SizedBox(height: 8),
              _InfoRow(
                label: 'Invoice Number',
                value: commission.invoiceNumber!,
              ),
            ],
            if (commission.paymentReference != null) ...[
              const SizedBox(height: 8),
              _InfoRow(
                label: 'Payment Reference',
                value: commission.paymentReference!,
              ),
            ],
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: commission.status == CommissionStatus.pending
                        ? () => _handleInvoice(context, commission)
                        : null,
                    child: const Text('Generate Invoice'),
                  ),
                ),
                if (commission.status == CommissionStatus.invoiced) ...[
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => _handleMarkPaid(context, commission),
                      child: const Text('Mark as Paid'),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _handleInvoice(BuildContext context, Commission commission) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Invoice generated for commission #${commission.id.substring(0, 8)}'),
        backgroundColor: AppTheme.secondaryColor,
      ),
    );
  }

  void _handleMarkPaid(BuildContext context, Commission commission) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Mark as Paid'),
        content: Text('Mark commission #${commission.id.substring(0, 8)} as paid?'),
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
                  content: Text('Commission marked as paid'),
                  backgroundColor: AppTheme.verifiedColor,
                ),
              );
            },
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  final CommissionStatus status;

  const _StatusChip({required this.status});

  @override
  Widget build(BuildContext context) {
    Color color;
    String label;

    switch (status) {
      case CommissionStatus.pending:
        color = AppTheme.warningColor;
        label = 'Pending';
        break;
      case CommissionStatus.invoiced:
        color = AppTheme.primaryColor;
        label = 'Invoiced';
        break;
      case CommissionStatus.paid:
        color = AppTheme.verifiedColor;
        label = 'Paid';
        break;
      case CommissionStatus.cancelled:
        color = AppTheme.errorColor;
        label = 'Cancelled';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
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
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(color: AppTheme.textSecondary),
        ),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}


