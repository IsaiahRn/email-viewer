import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:view_email/generated/l10n.dart';
import 'package:view_email/screens/splash_screen.dart';

import '../data/providers/email_provider.dart';
import '../values/constants.dart';
import '../widgets/email_widgets/email_attachment_card.dart';
import '../widgets/email_widgets/email_body_card.dart';
import '../widgets/generic/error_view.dart';
import '../widgets/generic/email_loading_skeleton_view.dart';
import '../widgets/email_widgets/email_screen_navigation.dart';

class EmailScreen extends ConsumerWidget {
  static const routeName = '/view/email/screen';

  const EmailScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncEmail = ref.watch(emailViewProvider);

    return Scaffold(
      appBar: AppBar(
        leadingWidth: AppConstants.hundredDimens,
        leading: TextButton.icon(
          onPressed: () {
            Navigator.pushNamed(
              context,
              SplashScreen.routeName,
            );
          },
          icon: const Icon(Icons.chevron_left_rounded),
          label: Text(Strings.of(context).inbox),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: AppConstants.eightDimens),
            child: EmailScreenNavigation(),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppConstants.sixteenDimens),
        child: asyncEmail.when(
          loading: () => const SkeletonEmailView(),
          error: (err, _) => ErrorView(
            title: Strings.of(context).errorTitle,
            message: Strings.of(context).errorBody,
            buttonLabel: Strings.of(context).retry,
            onRetry: () => ref.invalidate(emailViewProvider),
          ),
          data: (email) => ListView(
            children: [
              Text(
                email.subject,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
              const SizedBox(height: AppConstants.twelveDimens),
              _SenderRow(
                senderName: email.senderName,
                senderEmail: email.senderEmail,
              ),
              const SizedBox(height: AppConstants.sixteenDimens),
              EmailAttachmentCard(
                title: Strings.of(context).attachment,
                email: email,
                verifiedLabel: Strings.of(context).verified,
                failedLabel: Strings.of(context).verificationFailed,
                attachmentHiddenLabel: Strings.of(context).attachmentHidden,
                imageDecodeErrorLabel: Strings.of(context).imageDecodeError,
              ),
              const SizedBox(height: AppConstants.sixteenDimens),
              EmailBodyCard(
                title: Strings.of(context).body,
                email: email,
                verifiedLabel: Strings.of(context).verified,
                failedLabel: Strings.of(context).verificationFailed,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SenderRow extends StatelessWidget {
  final String senderName;
  final String senderEmail;

  const _SenderRow({
    required this.senderName,
    required this.senderEmail,
  });

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    final a = parts.isNotEmpty ? parts.first : '';
    final b = parts.length > 1 ? parts[1] : '';
    final i1 = a.isNotEmpty ? a[0] : 'I';
    final i2 = b.isNotEmpty ? b[0] : 'R';
    return (i1 + i2).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        CircleAvatar(
          radius: 22,
          child: Text(
            _initials(senderName),
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const SizedBox(width: AppConstants.twelveDimens),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                senderName,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '<$senderEmail>',
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
