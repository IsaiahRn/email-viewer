import 'package:flutter/material.dart';

import '../../data/models/email_view_data.dart';
import '../../values/constants.dart';
import '../generic/section_header.dart';
import '../generic/verified_badge.dart';

class EmailBodyCard extends StatelessWidget {
  final EmailViewData email;
  final String title;
  final String verifiedLabel;
  final String failedLabel;

  const EmailBodyCard({
    super.key,
    required this.email,
    required this.title,
    required this.verifiedLabel,
    required this.failedLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.forteenDimens),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.forteenDimens),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(
              title: title,
              trailing: VerifiedBadge(
                status: email.bodyVerification,
                verifiedLabel: verifiedLabel,
                failedLabel: failedLabel,
              ),
            ),
            const SizedBox(height: AppConstants.twelveDimens),
            Text(
              email.body,
              style: theme.textTheme.bodyLarge?.copyWith(
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
