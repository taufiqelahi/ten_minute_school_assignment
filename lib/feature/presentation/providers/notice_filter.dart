import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:school_notice/feature/domain/entities/notice.dart';
import 'package:school_notice/feature/domain/entities/notice_category.dart';

part 'notice_filter.freezed.dart';

@freezed
abstract class NoticeFilter with _$NoticeFilter {
  const factory NoticeFilter({
    @Default(false) bool unreadOnly,
    NoticeCategory? category,
  }) = _NoticeFilter;

  const NoticeFilter._();

  /// "All" chip is selected only when nothing is filtered.
  bool get isAll => !unreadOnly && category == null;

  bool matchesCategory(Notice notice) =>
      category == null || notice.category == category;

  bool matches(Notice notice) =>
      (!unreadOnly || !notice.isRead) && matchesCategory(notice);
}
