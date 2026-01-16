import 'package:flutter/material.dart';
import '../../values/constants.dart';

class EmailHeaderCard extends StatelessWidget {
  final String senderLabel;
  final String subjectLabel;
  final String senderName;
  final String senderEmail;
  final String subject;

  const EmailHeaderCard({
    super.key,
    required this.senderLabel,
    required this.subjectLabel,
    required this.senderName,
    required this.senderEmail,
    required this.subject,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.forteenDimens),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.forteenDimens),
        child: Column(
          children: [
            _row(context, senderLabel, '$senderName <$senderEmail>'),
            const SizedBox(height: AppConstants.tenDimens),
            _row(context, subjectLabel, subject),
          ],
        ),
      ),
    );
  }

  Widget _row(BuildContext context, String label, String value) {
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 110,
          child: Text(
            label,
            style: theme.textTheme.titleMedium,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: theme.textTheme.bodyLarge,
          ),
        ),
      ],
    );
  }
}
