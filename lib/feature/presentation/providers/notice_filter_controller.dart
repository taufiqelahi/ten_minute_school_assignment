import 'package:school_notice/feature/domain/entities/notice_category.dart';
import 'package:school_notice/feature/presentation/providers/notice_filter.dart';
import 'package:school_notice/feature/presentation/providers/notices_view_controller.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notice_filter_controller.g.dart';

@Riverpod(keepAlive: true)
class NoticeFilterController extends _$NoticeFilterController {
  @override
  NoticeFilter build() => const NoticeFilter();

  void showAll() => _apply(const NoticeFilter());

  void toggleUnread() {
    _apply(state.copyWith(unreadOnly: !state.unreadOnly));
  }

  void toggleCategory(NoticeCategory category) {
    _apply(
      state.copyWith(category: state.category == category ? null : category),
    );
  }

  void _apply(NoticeFilter next) {
    state = next;
    ref.read(noticesViewControllerProvider.notifier).reset();
  }
}
