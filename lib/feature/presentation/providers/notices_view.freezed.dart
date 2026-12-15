// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notices_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticesView {

/// The notice that is currently expanded in place (only one at a time).
 String? get expandedId;/// Notices opened since the filter / refresh last changed. In the Unread
/// filter these stay visible after being marked read, so the card the
/// person is reading does not vanish under their finger.
 Set<String> get openedIds;
/// Create a copy of NoticesView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticesViewCopyWith<NoticesView> get copyWith => _$NoticesViewCopyWithImpl<NoticesView>(this as NoticesView, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticesView&&(identical(other.expandedId, expandedId) || other.expandedId == expandedId)&&const DeepCollectionEquality().equals(other.openedIds, openedIds));
}


@override
int get hashCode => Object.hash(runtimeType,expandedId,const DeepCollectionEquality().hash(openedIds));

@override
String toString() {
  return 'NoticesView(expandedId: $expandedId, openedIds: $openedIds)';
}


}

/// @nodoc
abstract mixin class $NoticesViewCopyWith<$Res>  {
  factory $NoticesViewCopyWith(NoticesView value, $Res Function(NoticesView) _then) = _$NoticesViewCopyWithImpl;
@useResult
$Res call({
 String? expandedId, Set<String> openedIds
});




}
/// @nodoc
class _$NoticesViewCopyWithImpl<$Res>
    implements $NoticesViewCopyWith<$Res> {
  _$NoticesViewCopyWithImpl(this._self, this._then);

  final NoticesView _self;
  final $Res Function(NoticesView) _then;

/// Create a copy of NoticesView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? expandedId = freezed,Object? openedIds = null,}) {
  return _then(_self.copyWith(
expandedId: freezed == expandedId ? _self.expandedId : expandedId // ignore: cast_nullable_to_non_nullable
as String?,openedIds: null == openedIds ? _self.openedIds : openedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticesView].
extension NoticesViewPatterns on NoticesView {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticesView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticesView() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticesView value)  $default,){
final _that = this;
switch (_that) {
case _NoticesView():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticesView value)?  $default,){
final _that = this;
switch (_that) {
case _NoticesView() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? expandedId,  Set<String> openedIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticesView() when $default != null:
return $default(_that.expandedId,_that.openedIds);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? expandedId,  Set<String> openedIds)  $default,) {final _that = this;
switch (_that) {
case _NoticesView():
return $default(_that.expandedId,_that.openedIds);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? expandedId,  Set<String> openedIds)?  $default,) {final _that = this;
switch (_that) {
case _NoticesView() when $default != null:
return $default(_that.expandedId,_that.openedIds);case _:
  return null;

}
}

}

/// @nodoc


class _NoticesView implements NoticesView {
  const _NoticesView({this.expandedId,   Set<String> openedIds = const <String>{}}): _openedIds = openedIds;
  

/// The notice that is currently expanded in place (only one at a time).
@override final  String? expandedId;
/// Notices opened since the filter / refresh last changed. In the Unread
/// filter these stay visible after being marked read, so the card the
/// person is reading does not vanish under their finger.
 final  Set<String> _openedIds;
/// Notices opened since the filter / refresh last changed. In the Unread
/// filter these stay visible after being marked read, so the card the
/// person is reading does not vanish under their finger.
@override@JsonKey() Set<String> get openedIds {
  if (_openedIds is EqualUnmodifiableSetView) return _openedIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_openedIds);
}


/// Create a copy of NoticesView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticesViewCopyWith<_NoticesView> get copyWith => __$NoticesViewCopyWithImpl<_NoticesView>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticesView&&(identical(other.expandedId, expandedId) || other.expandedId == expandedId)&&const DeepCollectionEquality().equals(other._openedIds, _openedIds));
}


@override
int get hashCode => Object.hash(runtimeType,expandedId,const DeepCollectionEquality().hash(_openedIds));

@override
String toString() {
  return 'NoticesView(expandedId: $expandedId, openedIds: $openedIds)';
}


}

/// @nodoc
abstract mixin class _$NoticesViewCopyWith<$Res> implements $NoticesViewCopyWith<$Res> {
  factory _$NoticesViewCopyWith(_NoticesView value, $Res Function(_NoticesView) _then) = __$NoticesViewCopyWithImpl;
@override @useResult
$Res call({
 String? expandedId, Set<String> openedIds
});




}
/// @nodoc
class __$NoticesViewCopyWithImpl<$Res>
    implements _$NoticesViewCopyWith<$Res> {
  __$NoticesViewCopyWithImpl(this._self, this._then);

  final _NoticesView _self;
  final $Res Function(_NoticesView) _then;

/// Create a copy of NoticesView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? expandedId = freezed,Object? openedIds = null,}) {
  return _then(_NoticesView(
expandedId: freezed == expandedId ? _self.expandedId : expandedId // ignore: cast_nullable_to_non_nullable
as String?,openedIds: null == openedIds ? _self._openedIds : openedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}


}

// dart format on
