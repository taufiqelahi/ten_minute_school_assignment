import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:school_notice/core/localization/l10n_extension.dart';
import 'package:school_notice/core/theme/theme_context.dart';
import 'package:school_notice/feature/domain/entities/notice.dart';
import 'package:school_notice/feature/domain/entities/notice_category.dart';
import 'package:school_notice/feature/presentation/utils/relative_time.dart';

/// One notice. Tapping the header expands it in place to show the full text.
///
/// Unread is signalled without relying on colour alone: bold title, a "New"
/// label with a dot, a thicker border and a filled icon. Read notices fade
/// back and use an outlined icon.
class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.serverTime,
    required this.expanded,
    required this.onTap,
    required this.onToggleRead,
    required this.onOpenLink,
  });

  final Notice notice;
  final DateTime serverTime;
  final bool expanded;
  final VoidCallback onTap;
  final VoidCallback onToggleRead;
  final VoidCallback onOpenLink;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final colors = context.appColors;
    final sp = context.spacing;
    final lang = context.locale.languageCode;

    final unread = !notice.isRead;
    final time = formatNoticeTime(notice.publishedAt, serverTime, lang);
    final categoryLabel = context.t('category.${notice.category.name}');
    final statusLabel =
        context.t(unread ? 'notice.unread_label' : 'notice.read_label');
    final faded = !unread && !expanded;

    return AnimatedOpacity(
      opacity: faded ? 0.62 : 1,
      duration: const Duration(milliseconds: 200),
      child: Material(
        color: unread ? colors.unreadSurface : scheme.surface,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(sp.radius),
          side: BorderSide(
            color: unread ? scheme.primary : scheme.outlineVariant,
            width: unread ? 1.5 : 1,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              button: true,
              expanded: expanded,
              excludeSemantics: true,
              label: '$statusLabel. ${notice.title(lang)}. $time. $categoryLabel',
              onTap: onTap,
              customSemanticsActions: {
                CustomSemanticsAction(
                  label: context.t(
                    unread ? 'notice.mark_read' : 'notice.mark_unread',
                  ),
                ): onToggleRead,
              },
              child: InkWell(
                onTap: onTap,
                child: Padding(
                  padding: EdgeInsets.all(sp.md),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _CategoryTile(
                        category: notice.category,
                        unread: unread,
                      ),
                      SizedBox(width: sp.sm),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              notice.title(lang),
                              maxLines: expanded ? null : 2,
                              overflow: expanded ? null : TextOverflow.ellipsis,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight:
                                    unread ? FontWeight.w700 : FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: sp.xxs / 2),
                            Text(
                              '$time · $categoryLabel',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (unread) ...[
                        SizedBox(width: sp.xs),
                        _NewLabel(label: context.t('notice.new')),
                      ],
                      SizedBox(width: sp.xxs),
                      AnimatedRotation(
                        turns: expanded ? 0.5 : 0,
                        duration: const Duration(milliseconds: 200),
                        child: Icon(
                          Icons.expand_more,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeInOut,
              alignment: Alignment.topCenter,
              child: expanded
                  ? Padding(
                      padding: EdgeInsets.fromLTRB(sp.md, 0, sp.md, sp.md),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Divider(),
                          SizedBox(height: sp.sm),
                          Text(
                            notice.body(lang),
                            style: theme.textTheme.bodyMedium?.copyWith(
                              height: 1.5,
                            ),
                          ),
                          if (notice.hasLink) ...[
                            SizedBox(height: sp.sm),
                            ActionChip(
                              avatar: const Icon(Icons.attach_file),
                              label: Text(notice.linkLabel ?? notice.linkUrl!),
                              onPressed: onOpenLink,
                            ),
                          ],
                        ],
                      ),
                    )
                  : const SizedBox(width: double.infinity),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({required this.category, required this.unread});

  final NoticeCategory category;
  final bool unread;

  IconData get _icon {
    return switch (category) {
      NoticeCategory.exams => unread ? Icons.campaign : Icons.campaign_outlined,
      NoticeCategory.classes =>
        unread ? Icons.videocam : Icons.videocam_outlined,
      NoticeCategory.general =>
        unread ? Icons.description : Icons.description_outlined,
    };
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final colors = context.appColors;
    final sp = context.spacing;

    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: unread ? scheme.primaryContainer : scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(sp.radiusSm),
      ),
      child: Icon(
        _icon,
        color: unread ? colors.accent : scheme.onSurfaceVariant,
      ),
    );
  }
}

class _NewLabel extends StatelessWidget {
  const _NewLabel({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final sp = context.spacing;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.circle, size: 8, color: colors.accent),
        SizedBox(width: sp.xxs),
        Text(
          label,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: colors.accent,
                fontWeight: FontWeight.w800,
              ),
        ),
      ],
    );
  }
}
