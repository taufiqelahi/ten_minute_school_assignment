// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_view_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(NoticesViewController)
const noticesViewControllerProvider = NoticesViewControllerProvider._();

final class NoticesViewControllerProvider
    extends $NotifierProvider<NoticesViewController, NoticesView> {
  const NoticesViewControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesViewControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesViewControllerHash();

  @$internal
  @override
  NoticesViewController create() => NoticesViewController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticesView value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticesView>(value),
    );
  }
}

String _$noticesViewControllerHash() =>
    r'5f004e8e25fb48c815363aeb441df279190f3d48';

abstract class _$NoticesViewController extends $Notifier<NoticesView> {
  NoticesView build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<NoticesView, NoticesView>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NoticesView, NoticesView>,
              NoticesView,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
