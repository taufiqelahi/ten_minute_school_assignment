import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notice_events.g.dart';

/// A one-off message for the screen to show in a snackbar.
///
/// Deliberately not `const`: every emission must be a new instance so that
/// listeners fire even when the same message is repeated.
final class NoticeEvent {
  NoticeEvent({
    required this.messageKey,
    this.actionLabelKey,
    this.onAction,
    this.isFailure = false,
  });

  final String messageKey;
  final String? actionLabelKey;
  final Future<void> Function()? onAction;
  final bool isFailure;
}

@Riverpod(keepAlive: true)
class NoticeEvents extends _$NoticeEvents {
  @override
  NoticeEvent? build() => null;

  void emit(NoticeEvent event) => state = event;
}
