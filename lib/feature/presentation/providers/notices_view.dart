import 'package:freezed_annotation/freezed_annotation.dart';

part 'notices_view.freezed.dart';

/// Transient list UI state.
@freezed
abstract class NoticesView with _$NoticesView {
  const factory NoticesView({
    /// The notice that is currently expanded in place (only one at a time).
    String? expandedId,

    /// Notices opened since the filter / refresh last changed. In the Unread
    /// filter these stay visible after being marked read, so the card the
    /// person is reading does not vanish under their finger.
    @Default(<String>{}) Set<String> openedIds,
  }) = _NoticesView;
}
