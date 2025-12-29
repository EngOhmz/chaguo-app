import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/child_model.dart';

class ProfileTypeBadge extends StatelessWidget {
  final ProfileType profileType;
  final bool compact;

  const ProfileTypeBadge({
    super.key,
    required this.profileType,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final isPremium = profileType == ProfileType.premium;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 12,
        vertical: compact ? 4 : 6,
      ),
      decoration: BoxDecoration(
        color: isPremium
            ? AppTheme.accentColor.withOpacity(0.1)
            : AppTheme.textTertiary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isPremium) ...[
            Icon(
              Icons.star,
              size: compact ? 14 : 16,
              color: AppTheme.accentColor,
            ),
            const SizedBox(width: 4),
          ],
          Text(
            isPremium ? 'Premium' : 'Basic',
            style: TextStyle(
              color: isPremium ? AppTheme.accentColor : AppTheme.textSecondary,
              fontSize: compact ? 11 : 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}


