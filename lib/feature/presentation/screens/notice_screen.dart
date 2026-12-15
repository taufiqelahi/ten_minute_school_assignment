import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_notice/core/localization/l10n_extension.dart';
import 'package:school_notice/core/theme/theme_context.dart';
import 'package:school_notice/feature/domain/failures/notices_failure.dart';
import 'package:school_notice/feature/presentation/providers/notice_events.dart';
import 'package:school_notice/feature/presentation/providers/notice_filter_controller.dart';
import 'package:school_notice/feature/presentation/providers/notices_controller.dart';
import 'package:school_notice/feature/presentation/providers/notices_selectors.dart';
import 'package:school_notice/feature/presentation/providers/notices_view_controller.dart';
import 'package:school_notice/feature/presentation/widgets/filter_bar.dart';
import 'package:school_notice/feature/presentation/widgets/notice_card.dart';
import 'package:school_notice/feature/presentation/widgets/notice_skeleton.dart';
import 'package:school_notice/feature/presentation/widgets/notices_header.dart';
import 'package:school_notice/feature/presentation/widgets/settings_sheet.dart';
import 'package:school_notice/feature/presentation/widgets/status_view.dart';
import 'package:url_launcher/url_launcher.dart';

/// The single screen of the app. Presentation only: it talks to providers and
/// domain types, never to the data layer.
class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<NoticeEvent?>(noticeEventsProvider, (previous, next) {
      if (next != null) _showEvent(context, next);
    });

    final feed = ref.watch(noticesControllerProvider);
    final controller = ref.read(noticesControllerProvider.notifier);
    final scheme = Theme.of(context).colorScheme;
    final sp = context.spacing;

    final data = feed.value;
    final hasNotices = data != null && data.notices.isNotEmpty;

    final Widget body = switch (feed) {
      AsyncData(:final value) when value.notices.isEmpty => _PullToRefresh(
        onRefresh: controller.refresh,
        child: StatusView(
          icon: Icons.campaign_outlined,
          iconColor: context.appColors.accent,
          iconBackground: scheme.primaryContainer,
          title: context.t('empty.title'),
          message: context.t('empty.message'),
        ),
      ),
      AsyncData(:final value) => _NoticeList(serverTime: value.serverTime),
      AsyncError(:final error) => _PullToRefresh(
        onRefresh: controller.refresh,
        child: StatusView(
          icon: Icons.warning_amber_rounded,
          iconColor: scheme.error,
          iconBackground: scheme.errorContainer,
          title: context.t('error.title'),
          message: context.t(
            switch (error) {
              NetworkFailure() => 'error.message_network',
              ServerFailure() => 'error.message_server',
              _ => 'error.message_unknown',
            },
          ),
          actionLabel: context.t('actions.retry'),
          onAction: controller.retryLoad,
        ),
      ),
      _ => const NoticeSkeletonList(),
    };

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(sp.md, sp.sm, sp.md, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              NoticesHeader(
                showActions: hasNotices,
                onOpenSettings: () => showSettingsSheet(context),
              ),
              if (hasNotices) ...[
                SizedBox(height: sp.xs),
                const NoticeFilterBar(),
                SizedBox(height: sp.sm),
              ],
              Expanded(child: body),
            ],
          ),
        ),
      ),
    );
  }

  void _showEvent(BuildContext context, NoticeEvent event) {
    final onAction = event.onAction;
    final actionKey = event.actionLabelKey;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(context.t(event.messageKey)),
          duration: Duration(seconds: event.isFailure ? 6 : 4),
          action: onAction != null && actionKey != null
              ? SnackBarAction(
            label: context.t(actionKey),
            onPressed: () => unawaited(onAction()),
          )
              : null,
        ),
      );
  }
}

class _NoticeList extends ConsumerWidget {
  const _NoticeList({required this.serverTime});

  final DateTime serverTime;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final visible = ref.watch(visibleNoticesProvider);
    final view = ref.watch(noticesViewControllerProvider);
    final filter = ref.watch(noticeFilterControllerProvider);
    final controller = ref.read(noticesControllerProvider.notifier);
    final scheme = Theme.of(context).colorScheme;
    final sp = context.spacing;

    if (visible.isEmpty) {
      final caughtUp = filter.unreadOnly;
      return _PullToRefresh(
        onRefresh: controller.refresh,
        child: StatusView(
          icon: caughtUp ? Icons.check_circle_outline : Icons.filter_list_off,
          iconColor: context.appColors.accent,
          iconBackground: scheme.primaryContainer,
          title: context.t(
            caughtUp ? 'caught_up.title' : 'filtered_empty.title',
          ),
          message: context.t(
            caughtUp ? 'caught_up.message' : 'filtered_empty.message',
          ),
          actionLabel: caughtUp ? null : context.t('filtered_empty.action'),
          onAction: caughtUp
              ? null
              : ref.read(noticeFilterControllerProvider.notifier).showAll,
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: controller.refresh,
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        // Leaves room so the floating snackbar never hides the last card.
        padding: EdgeInsets.only(bottom: sp.xl * 2 + sp.lg),
        itemCount: visible.length,
        separatorBuilder: (_, _) => SizedBox(height: sp.sm),
        itemBuilder: (context, index) {
          final notice = visible[index];

          void toggleRead() => unawaited(
            controller.setRead(
              notice.id,
              isRead: !notice.isRead,
              offerUndo: true,
            ),
          );

          return Dismissible(
            key: ValueKey('notice-${notice.id}'),
            // Swipe toggles read / unread, then the card springs back.
            confirmDismiss: (_) async {
              toggleRead();
              return false;
            },
            background: _SwipeBackground(
              markRead: !notice.isRead,
              alignment: AlignmentDirectional.centerStart,
            ),
            secondaryBackground: _SwipeBackground(
              markRead: !notice.isRead,
              alignment: AlignmentDirectional.centerEnd,
            ),
            child: NoticeCard(
              notice: notice,
              serverTime: serverTime,
              expanded: view.expandedId == notice.id,
              onToggleRead: toggleRead,
              onOpenLink: () => unawaited(_openLink(context, notice.linkUrl!)),
              onTap: () {
                ref.read(noticesViewControllerProvider.notifier).toggle(notice.id);
                // Opening marks it read straight away (optimistic).
                if (!notice.isRead) unawaited(controller.markRead(notice.id));
              },
            ),
          );
        },
      ),
    );
  }

  Future<void> _openLink(BuildContext context, String url) async {
    final messenger = ScaffoldMessenger.of(context);
    final failedText = context.t('snackbar.link_failed');
    var opened = false;
    try {
      opened = await launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      );
    } on Object {
      opened = false;
    }
    if (!opened) {
      messenger.showSnackBar(SnackBar(content: Text(failedText)));
    }
  }
}

class _SwipeBackground extends StatelessWidget {
  const _SwipeBackground({required this.markRead, required this.alignment});

  final bool markRead;
  final AlignmentGeometry alignment;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final colors = context.appColors;
    final sp = context.spacing;

    return Container(
      alignment: alignment,
      padding: EdgeInsets.symmetric(horizontal: sp.lg),
      decoration: BoxDecoration(
        color: scheme.primaryContainer,
        borderRadius: BorderRadius.circular(sp.radius),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            markRead ? Icons.drafts_outlined : Icons.mark_email_unread_outlined,
            color: colors.accent,
          ),
          SizedBox(width: sp.xs),
          Text(
            context.t(markRead ? 'notice.mark_read' : 'notice.mark_unread'),
            style: TextStyle(color: colors.accent, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class _PullToRefresh extends StatelessWidget {
  const _PullToRefresh({required this.onRefresh, required this.child});

  final Future<void> Function() onRefresh;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [SliverFillRemaining(hasScrollBody: false, child: child)],
      ),
    );
  }
}