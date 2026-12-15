import 'package:school_notice/feature/presentation/providers/notices_view.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notices_view_controller.g.dart';

@Riverpod(keepAlive: true)
class NoticesViewController extends _$NoticesViewController {
  @override
  NoticesView build() => const NoticesView();

  void toggle(String id) {
    if (state.expandedId == id) {
      state = state.copyWith(expandedId: null);
    } else {
      state = state.copyWith(
        expandedId: id,
        openedIds: {...state.openedIds, id},
      );
    }
  }

  void reset() => state = const NoticesView();
}
