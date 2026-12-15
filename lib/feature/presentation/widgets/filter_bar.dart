import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:school_notice/core/localization/l10n_extension.dart';
import 'package:school_notice/core/theme/theme_context.dart';
import 'package:school_notice/feature/domain/entities/notice_category.dart';
import 'package:school_notice/feature/presentation/providers/notice_filter_controller.dart';
import 'package:school_notice/feature/presentation/providers/notices_selectors.dart';

/// All / Unread (with count) plus category chips.
class NoticeFilterBar extends ConsumerWidget {
  const NoticeFilterBar({super.key});

  static const _categories = [
    NoticeCategory.exams,
    NoticeCategory.classes,
    NoticeCategory.general,
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filter = ref.watch(noticeFilterControllerProvider);
    final unread = ref.watch(unreadCountProvider);
    final controller = ref.read(noticeFilterControllerProvider.notifier);
    final sp = context.spacing;

    return Wrap(
      spacing: sp.xs,
      runSpacing: sp.xs,
      children: [
        FilterPill(
          label: context.t('filters.all'),
          selected: filter.isAll,
          onTap: controller.showAll,
        ),
        FilterPill(
          label: context.t('filters.unread'),
          selected: filter.unreadOnly,
          count: unread,
          onTap: controller.toggleUnread,
        ),
        for (final category in _categories)
          FilterPill(
            label: context.t('category.${category.name}'),
            selected: filter.category == category,
            onTap: () => controller.toggleCategory(category),
          ),
      ],
    );
  }
}

class FilterPill extends StatelessWidget {
  const FilterPill({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.count,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final int? count;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final colors = context.appColors;
    final sp = context.spacing;
    final numbers = NumberFormat.decimalPattern(context.locale.languageCode);

    final foreground = selected ? colors.onAccent : colors.accent;
    final showCount = (count ?? 0) > 0;
    final semanticsLabel =
        showCount ? '$label, ${numbers.format(count)}' : label;

    return Semantics(
      button: true,
      selected: selected,
      excludeSemantics: true,
      label: semanticsLabel,
      onTap: onTap,
      child: Material(
        color: selected ? colors.accent : Colors.transparent,
        shape: StadiumBorder(
          side: BorderSide(color: selected ? colors.accent : scheme.outline),
        ),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 40),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: sp.sm),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (selected) ...[
                    Icon(Icons.check, size: 16, color: foreground),
                    SizedBox(width: sp.xxs),
                  ],
                  Text(
                    label,
                    style: TextStyle(
                      color: foreground,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (showCount) ...[
                    SizedBox(width: sp.xs),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: sp.xs - 2),
                      constraints: const BoxConstraints(minWidth: 20),
                      decoration: BoxDecoration(
                        color: selected ? colors.onAccent : colors.accent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        numbers.format(count),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: selected ? colors.accent : colors.onAccent,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
