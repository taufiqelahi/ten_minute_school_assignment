import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_notice/feature/domain/entities/notice.dart';
import 'package:school_notice/feature/presentation/providers/notice_filter_controller.dart';
import 'package:school_notice/feature/presentation/providers/notices_controller.dart';
import 'package:school_notice/feature/presentation/providers/notices_view_controller.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notices_selectors.g.dart';

/// Number shown in the header badge and on the Unread chip.
@riverpod
int unreadCount(Ref ref) {
  return ref.watch(
    noticesControllerProvider.select((value) => value.value?.unreadCount ?? 0),
  );
}

/// Notices after the filter chips are applied, newest first.
@riverpod
List<Notice> visibleNotices(Ref ref) {
  final feed = ref.watch(noticesControllerProvider).value;
  if (feed == null) return const [];

  final filter = ref.watch(noticeFilterControllerProvider);
  final opened = ref.watch(
    noticesViewControllerProvider.select((view) => view.openedIds),
  );

  final visible = [
    for (final notice in feed.notices)
      if (filter.matches(notice) ||
          (opened.contains(notice.id) && filter.matchesCategory(notice)))
        notice,
  ]..sort((a, b) => b.publishedAt.compareTo(a.publishedAt));
  return visible;
}
