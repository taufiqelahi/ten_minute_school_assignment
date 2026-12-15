import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'debug_switch.freezed.dart';
part 'debug_switch.g.dart';

@freezed
abstract class DebugFailures with _$DebugFailures {
  const factory DebugFailures({
    @Default(false) bool failNextLoad,
    @Default(false) bool failNextSave,
  }) = _DebugFailures;
}

/// Debug switch: makes the next load or the next save fail exactly once.
/// The mock API calls the `consume…` methods, which reset the flag.
@Riverpod(keepAlive: true)
class DebugSwitch extends _$DebugSwitch {
  @override
  DebugFailures build() => const DebugFailures();

  void setFailNextLoad(bool value) {
    state = state.copyWith(failNextLoad: value);
  }

  void setFailNextSave(bool value) {
    state = state.copyWith(failNextSave: value);
  }

  bool consumeLoadFailure() {
    final shouldFail = state.failNextLoad;
    if (shouldFail) state = state.copyWith(failNextLoad: false);
    return shouldFail;
  }

  bool consumeSaveFailure() {
    final shouldFail = state.failNextSave;
    if (shouldFail) state = state.copyWith(failNextSave: false);
    return shouldFail;
  }
}
