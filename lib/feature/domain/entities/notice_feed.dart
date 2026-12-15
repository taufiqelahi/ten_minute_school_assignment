
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:school_notice/feature/domain/entities/notice.dart';

part 'notice_feed.freezed.dart';

/// The notices plus the server clock, so relative times ("2 h ago")
/// are computed against the same "now" the data was produced with.
@freezed
abstract class NoticeFeed with _$NoticeFeed {
  const factory NoticeFeed({
    required DateTime serverTime,
    required List<Notice> notices,
  }) = _NoticeFeed;

  const NoticeFeed._();

  int get unreadCount =>
      notices.where((notice) => !notice.isRead).length;

  Notice? byId(String id) {
    for (final notice in notices) {
      if (notice.id == id) return notice;
    }
    return null;
  }

  NoticeFeed withRead(String id, {required bool isRead}) {
    return copyWith(
      notices: [
        for (final notice in notices)
          if (notice.id == id)
            notice.copyWith(isRead: isRead)
          else
            notice,
      ],
    );
  }

  NoticeFeed withAllRead() {
    return copyWith(
      notices: [
        for (final notice in notices)
          notice.copyWith(isRead: true),
      ],
    );
  }

  /// Puts the given notices back to unread (used to roll back "mark all").
  NoticeFeed withUnread(Set<String> ids) {
    return copyWith(
      notices: [
        for (final notice in notices)
          if (ids.contains(notice.id))
            notice.copyWith(isRead: false)
          else
            notice,
      ],
    );
  }
}
