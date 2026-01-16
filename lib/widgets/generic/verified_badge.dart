import 'package:flutter/material.dart';
import '../../data/enums/verification_status.dart';
import '../../values/colors.dart';

class VerifiedBadge extends StatelessWidget {
  final VerificationStatus status;
  final String verifiedLabel;
  final String failedLabel;

  const VerifiedBadge({
    super.key,
    required this.status,
    required this.verifiedLabel,
    required this.failedLabel,
  });

  @override
  Widget build(BuildContext context) {
    final isOk = status == VerificationStatus.verified;

    final bg = isOk ? AppColors.successBg : AppColors.dangerBg;
    final fg = isOk ? AppColors.success : AppColors.danger;
    final label = isOk ? verifiedLabel : failedLabel;
    final icon = isOk ? Icons.verified_rounded : Icons.error_rounded;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: fg.withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: fg),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(color: fg, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
