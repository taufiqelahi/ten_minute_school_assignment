import 'package:school_notice/feature/di/notices_providers.dart';
import 'package:school_notice/feature/domain/entities/notice_feed.dart';
import 'package:school_notice/feature/domain/failures/notices_failure.dart';
import 'package:school_notice/feature/domain/repositories/notices_repository.dart';
import 'package:school_notice/feature/presentation/providers/notice_events.dart';
import 'package:school_notice/feature/presentation/providers/notices_view_controller.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notices_controller.g.dart';

@Riverpod(keepAlive: true)
class NoticesController extends _$NoticesController {
  /// Ids with a save in flight: protects against double taps.
  final Set<String> _inFlight = {};
  bool _markAllInFlight = false;

  NoticesRepository get _repository => ref.read(noticesRepositoryProvider);

  @override
  Future<NoticeFeed> build() {
    return ref.watch(noticesRepositoryProvider).fetchNotices();
  }

  /// Retry after the initial load failed: shows the skeleton again.
  Future<void> retryLoad() async {
    state = const AsyncLoading<NoticeFeed>();
    state = await AsyncValue.guard<NoticeFeed>(_repository.fetchNotices);
    ref.read(noticesViewControllerProvider.notifier).reset();
  }

  /// Pull to refresh. Keeps the current list if the refresh fails.
  Future<void> refresh() async {
    try {
      final feed = await _repository.fetchNotices();
      state = AsyncData(feed);
      ref.read(noticesViewControllerProvider.notifier).reset();
    } on NoticesFailure catch (error, stackTrace) {
      if (state.hasValue) {
        _emit(
          NoticeEvent(messageKey: 'snackbar.refresh_failed', isFailure: true),
        );
      } else {
        state = AsyncError<NoticeFeed>(error, stackTrace);
      }
    }
  }

  /// Optimistic read / unread. Rolls back and offers Retry if the save fails.
  Future<void> setRead(
    String id, {
    required bool isRead,
    bool offerUndo = false,
  }) async {
    final feed = state.value;
    final before = feed?.byId(id);
    if (feed == null || before == null || before.isRead == isRead) return;
    if (!_inFlight.add(id)) return; // A save for this notice is running.

    state = AsyncData(feed.withRead(id, isRead: isRead));
    try {
      await _repository.setRead(id, isRead: isRead);
      if (offerUndo) {
        _emit(
          NoticeEvent(
            messageKey:
                isRead ? 'snackbar.marked_read' : 'snackbar.marked_unread',
            actionLabelKey: 'actions.undo',
            onAction: () => setRead(id, isRead: !isRead),
          ),
        );
      }
    } on NoticesFailure {
      _restore(id, isRead: before.isRead);
      _emit(
        NoticeEvent(
          messageKey: isRead
              ? 'snackbar.mark_read_failed'
              : 'snackbar.mark_unread_failed',
          actionLabelKey: 'actions.retry',
          onAction: () => setRead(id, isRead: isRead, offerUndo: offerUndo),
          isFailure: true,
        ),
      );
    } finally {
      _inFlight.remove(id);
    }
  }

  Future<void> markRead(String id) => setRead(id, isRead: true);

  /// Optimistic "Mark all read" with rollback of exactly the items it changed.
  Future<void> markAllRead() async {
    final feed = state.value;
    if (feed == null || feed.unreadCount == 0 || _markAllInFlight) return;
    _markAllInFlight = true;

    final previouslyUnread = {
      for (final notice in feed.notices)
        if (!notice.isRead) notice.id,
    };
    state = AsyncData(feed.withAllRead());
    try {
      await _repository.markAllRead();
    } on NoticesFailure {
      final current = state.value;
      if (current != null) state = AsyncData(current.withUnread(previouslyUnread));
      _emit(
        NoticeEvent(
          messageKey: 'snackbar.mark_all_failed',
          actionLabelKey: 'actions.retry',
          onAction: markAllRead,
          isFailure: true,
        ),
      );
    } finally {
      _markAllInFlight = false;
    }
  }

  void _restore(String id, {required bool isRead}) {
    final current = state.value;
    if (current == null) return;
    state = AsyncData(current.withRead(id, isRead: isRead));
  }

  void _emit(NoticeEvent event) {
    ref.read(noticeEventsProvider.notifier).emit(event);
  }
}
