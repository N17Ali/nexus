import 'package:flutter/material.dart';
import 'package:nexus/core/utils/permission_translator.dart';

class PermissionChips extends StatelessWidget {
  final List<String> permissions;

  const PermissionChips({super.key, required this.permissions});

  static const double _chipHorizontalPadding = 8.0;
  static const double _chipSpacing = 4.0;

  double _calculateTextWidth(String text, TextStyle style) {
    final textPainter = TextPainter(
      text: TextSpan(text: text, style: style),
      maxLines: 1,
      textDirection: TextDirection.rtl,
    )..layout();

    return textPainter.size.width;
  }

  Widget _buildChip(String label, BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: _chipHorizontalPadding,
        vertical: _chipSpacing,
      ),
      margin: const EdgeInsets.only(left: _chipSpacing),
      decoration: BoxDecoration(
        color: theme.colorScheme.secondary,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Text(
        label,
        style: theme.textTheme.bodyMedium!.copyWith(
          color: theme.colorScheme.onSecondary,
        ),
      ),
    );
  }

  Widget buildOverflowChip(int count, BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: _chipHorizontalPadding,
        vertical: _chipSpacing,
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.primary,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Text(
        '+$count',
        style: theme.textTheme.bodyMedium!.copyWith(
          color: theme.colorScheme.onSecondary,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (permissions.isEmpty) {
      return const Text('-');
    }
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxWidth = constraints.maxWidth;
        double usedWidth = 0;
        List<Widget> children = [];
        int hiddenCount = 0;

        const chipHorizontalPadding = _chipHorizontalPadding * 2;
        const chipSpacing = _chipSpacing;

        final textStyle = Theme.of(context).textTheme.bodyMedium!;

        final labels = permissions
            .map((permission) => translatePermissionToPersian(permission))
            .toList();

        for (var label in labels) {
          final textWidth = _calculateTextWidth(label, textStyle);
          final chipWidth = textWidth + chipHorizontalPadding * 2;

          final totalWidth = chipWidth + (children.isEmpty ? 0 : chipSpacing);

          if (usedWidth + totalWidth <= maxWidth) {
            children.add(_buildChip(label, context));
            usedWidth += totalWidth;
          } else {
            hiddenCount++;
          }
        }

        if (hiddenCount > 0) {
          final overflowText = '+$hiddenCount';
          final overflowWidth =
              _calculateTextWidth(overflowText, textStyle) +
              chipHorizontalPadding * 2;

          if (usedWidth + chipSpacing + overflowWidth <= maxWidth) {
            children.add(buildOverflowChip(hiddenCount, context));
          } else if (children.isNotEmpty) {
            children.removeLast();
            hiddenCount++;
            children.add(buildOverflowChip(hiddenCount, context));
          } else {
            children.add(buildOverflowChip(hiddenCount, context));
          }
        }

        return Row(children: children);
      },
    );
  }
}
