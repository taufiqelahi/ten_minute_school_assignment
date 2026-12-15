// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'debug_switch.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Debug switch: makes the next load or the next save fail exactly once.
/// The mock API calls the `consume…` methods, which reset the flag.

@ProviderFor(DebugSwitch)
const debugSwitchProvider = DebugSwitchProvider._();

/// Debug switch: makes the next load or the next save fail exactly once.
/// The mock API calls the `consume…` methods, which reset the flag.
final class DebugSwitchProvider
    extends $NotifierProvider<DebugSwitch, DebugFailures> {
  /// Debug switch: makes the next load or the next save fail exactly once.
  /// The mock API calls the `consume…` methods, which reset the flag.
  const DebugSwitchProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'debugSwitchProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$debugSwitchHash();

  @$internal
  @override
  DebugSwitch create() => DebugSwitch();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DebugFailures value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DebugFailures>(value),
    );
  }
}

String _$debugSwitchHash() => r'9f26fd534db9da788f965e0c71bcabcf65665388';

/// Debug switch: makes the next load or the next save fail exactly once.
/// The mock API calls the `consume…` methods, which reset the flag.

abstract class _$DebugSwitch extends $Notifier<DebugFailures> {
  DebugFailures build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<DebugFailures, DebugFailures>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DebugFailures, DebugFailures>,
              DebugFailures,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
