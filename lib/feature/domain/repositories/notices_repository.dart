import 'package:school_notice/feature/domain/entities/notice_feed.dart';

abstract interface class NoticesRepository {
  /// Throws a `NoticesFailure` when the request fails.
  Future<NoticeFeed> fetchNotices({bool unreadOnly = false});

  /// Persists the read flag of one notice. Throws a `NoticesFailure`.
  Future<void> setRead(String id, {required bool isRead});

  /// Marks every notice as read and returns how many changed.
  Future<int> markAllRead();
}
