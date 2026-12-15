import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:school_notice/core/localization/l10n_extension.dart';
import 'package:school_notice/core/theme/theme_context.dart';
import 'package:school_notice/feature/presentation/providers/notices_controller.dart';
import 'package:school_notice/feature/presentation/providers/notices_selectors.dart';

/// Title, unread count badge, "Mark all read" and the settings button.
class NoticesHeader extends ConsumerWidget {
  const NoticesHeader({
    super.key,
    required this.showActions,
    required this.onOpenSettings,
  });

  final bool showActions;
  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unread = ref.watch(unreadCountProvider);
    final sp = context.spacing;

    return Row(
      children: [
        Expanded(
          child: Row(
            children: [
              Flexible(
                child: Semantics(
                  header: true,
                  child: Text(
                    context.t('app.title'),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                ),
              ),
              if (showActions && unread > 0) ...[
                SizedBox(width: sp.xs),
                _UnreadBadge(count: unread),
              ],
            ],
          ),
        ),
        if (showActions)
          TextButton(
            onPressed: unread == 0
                ? null
                : ref.read(noticesControllerProvider.notifier).markAllRead,
            child: Text(context.t('header.mark_all_read')),
          ),
        IconButton(
          tooltip: context.t('header.settings'),
          onPressed: onOpenSettings,
          icon: const Icon(Icons.tune),
        ),
      ],
    );
  }
}

class _UnreadBadge extends StatelessWidget {
  const _UnreadBadge({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final sp = context.spacing;
    final numbers = NumberFormat.decimalPattern(context.locale.languageCode);
    final formatted = numbers.format(count);

    return Semantics(
      label: context.t('a11y.unread_count', args: [formatted]),
      excludeSemantics: true,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        transitionBuilder: (child, animation) =>
            ScaleTransition(scale: animation, child: child),
        child: Container(
          key: ValueKey(count),
          constraints: const BoxConstraints(minWidth: 24, minHeight: 24),
          padding: EdgeInsets.symmetric(horizontal: sp.xs),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: colors.accent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            formatted,
            style: TextStyle(
              color: colors.onAccent,
              fontSize: 13,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ),
    );
  }
}
