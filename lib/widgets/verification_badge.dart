import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/school_model.dart';

class VerificationBadge extends StatelessWidget {
  final SchoolVerificationStatus status;
  final bool showLabel;

  const VerificationBadge({
    super.key,
    required this.status,
    this.showLabel = true,
  });

  @override
  Widget build(BuildContext context) {
    Color color;
    IconData icon;
    String label;

    switch (status) {
      case SchoolVerificationStatus.verified:
        color = AppTheme.verifiedColor;
        icon = Icons.verified;
        label = 'Verified';
        break;
      case SchoolVerificationStatus.pending:
        color = AppTheme.warningColor;
        icon = Icons.pending;
        label = 'Pending';
        break;
      case SchoolVerificationStatus.rejected:
        color = AppTheme.errorColor;
        icon = Icons.cancel;
        label = 'Rejected';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          if (showLabel) ...[
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ],
      ),
    );
  }
}


