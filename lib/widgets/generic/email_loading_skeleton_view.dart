import 'package:flutter/material.dart';
import '../../values/constants.dart';

class SkeletonEmailView extends StatefulWidget {
  const SkeletonEmailView({super.key});

  @override
  State<SkeletonEmailView> createState() => _SkeletonEmailViewState();
}

class _SkeletonEmailViewState extends State<SkeletonEmailView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(
        milliseconds: 1200,
      ),
    )..repeat();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, _) {
        final value = _animationController.value;

        return ListView(
          children: [
            _card(
              [
                _rowSkeleton(
                  leftWidth: AppConstants.hundredDimens,
                  rightWidth: double.infinity,
                  value: value,
                ),
                const SizedBox(height: AppConstants.tenDimens),
                _rowSkeleton(
                  leftWidth: AppConstants.hundredDimens,
                  rightWidth: 260,
                  value: value,
                ),
              ],
              value: value,
            ),
            const SizedBox(height: AppConstants.sixteenDimens),
            _card(
              [
                _line(140, value),
                const SizedBox(height: AppConstants.twelveDimens),
                _line(double.infinity, value),
                const SizedBox(height: AppConstants.tenDimens),
                _line(double.infinity, value),
                const SizedBox(height: AppConstants.tenDimens),
                _line(220, value),
              ],
              value: value,
            ),
            const SizedBox(height: AppConstants.sixteenDimens),
            _card(
              [
                _line(160, value),
                const SizedBox(height: AppConstants.twelveDimens),
                _box(height: 180, value: value),
              ],
              value: value,
            ),
          ],
        );
      },
    );
  }

  Widget _card(List<Widget> children, {required double value}) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.forteenDimens),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.forteenDimens),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: children,
        ),
      ),
    );
  }

  Widget _rowSkeleton({
    required double leftWidth,
    required double rightWidth,
    required double value,
  }) {
    return Row(
      children: [
        _box(
          width: leftWidth,
          height: AppConstants.eighteenDimens,
          value: value,
        ),
        const SizedBox(width: AppConstants.twelveDimens),
        Expanded(
          child: _box(
            width: rightWidth,
            height: AppConstants.eighteenDimens,
            value: value,
          ),
        ),
      ],
    );
  }

  Widget _line(double width, double value) => _box(
        width: width,
        height: AppConstants.sixteenDimens,
        value: value,
      );

  Widget _box({
    double width = double.infinity,
    required double height,
    required double value,
  }) {
    final base = Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF2A2E3A)
        : const Color(0xFFE6E7EE);

    final highlight = Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF3A4052)
        : const Color(0xFFF2F3F8);

    // shimmer band position
    final alignX = (value * 2) - 1;

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppConstants.tenDimens),
      child: SizedBox(
        width: width == double.infinity ? null : width,
        height: height,
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment(alignX - 1, 0),
              end: Alignment(alignX + 1, 0),
              colors: [base, highlight, base],
            ),
          ),
        ),
      ),
    );
  }
}
