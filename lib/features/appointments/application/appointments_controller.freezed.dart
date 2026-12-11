// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'appointments_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppointmentsListState {

 List<Appointment> get items; int get page; int get lastPage; bool get loading; bool get loadingMore; String? get error; String? get loadMoreError;/// نوبتی که درخواست لغوش در جریان است
 int? get cancellingId;
/// Create a copy of AppointmentsListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppointmentsListStateCopyWith<AppointmentsListState> get copyWith => _$AppointmentsListStateCopyWithImpl<AppointmentsListState>(this as AppointmentsListState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AppointmentsListState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppointmentsListState&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.lastPage, _this.lastPage) || other.lastPage == _this.lastPage)&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&(identical(other.loadingMore, _this.loadingMore) || other.loadingMore == _this.loadingMore)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.loadMoreError, _this.loadMoreError) || other.loadMoreError == _this.loadMoreError)&&(identical(other.cancellingId, _this.cancellingId) || other.cancellingId == _this.cancellingId));
}


@override
int get hashCode {
  final _this = this as AppointmentsListState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.page,_this.lastPage,_this.loading,_this.loadingMore,_this.error,_this.loadMoreError,_this.cancellingId);
}

@override
String toString() {
  final _this = this as AppointmentsListState;
  return 'AppointmentsListState(items: ${_this.items}, page: ${_this.page}, lastPage: ${_this.lastPage}, loading: ${_this.loading}, loadingMore: ${_this.loadingMore}, error: ${_this.error}, loadMoreError: ${_this.loadMoreError}, cancellingId: ${_this.cancellingId})';
}


}

/// @nodoc
abstract mixin class $AppointmentsListStateCopyWith<$Res>  {
  factory $AppointmentsListStateCopyWith(AppointmentsListState value, $Res Function(AppointmentsListState) _then) = _$AppointmentsListStateCopyWithImpl;
@useResult
$Res call({
 List<Appointment> items, int page, int lastPage, bool loading, bool loadingMore, String? error, String? loadMoreError, int? cancellingId
});




}
/// @nodoc
class _$AppointmentsListStateCopyWithImpl<$Res>
    implements $AppointmentsListStateCopyWith<$Res> {
  _$AppointmentsListStateCopyWithImpl(this._self, this._then);

  final AppointmentsListState _self;
  final $Res Function(AppointmentsListState) _then;

/// Create a copy of AppointmentsListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? page = null,Object? lastPage = null,Object? loading = null,Object? loadingMore = null,Object? error = freezed,Object? loadMoreError = freezed,Object? cancellingId = freezed,}) {
  return _then(AppointmentsListState(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<Appointment>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,lastPage: null == lastPage ? _self.lastPage : lastPage // ignore: cast_nullable_to_non_nullable
as int,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,loadMoreError: freezed == loadMoreError ? _self.loadMoreError : loadMoreError // ignore: cast_nullable_to_non_nullable
as String?,cancellingId: freezed == cancellingId ? _self.cancellingId : cancellingId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AppointmentsListState].
extension AppointmentsListStatePatterns on AppointmentsListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppointmentsListState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppointmentsListState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppointmentsListState value)  $default,){
final _that = this;
switch (_that) {
case _AppointmentsListState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppointmentsListState value)?  $default,){
final _that = this;
switch (_that) {
case _AppointmentsListState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Appointment> items,  int page,  int lastPage,  bool loading,  bool loadingMore,  String? error,  String? loadMoreError,  int? cancellingId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppointmentsListState() when $default != null:
return $default(_that.items,_that.page,_that.lastPage,_that.loading,_that.loadingMore,_that.error,_that.loadMoreError,_that.cancellingId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Appointment> items,  int page,  int lastPage,  bool loading,  bool loadingMore,  String? error,  String? loadMoreError,  int? cancellingId)  $default,) {final _that = this;
switch (_that) {
case _AppointmentsListState():
return $default(_that.items,_that.page,_that.lastPage,_that.loading,_that.loadingMore,_that.error,_that.loadMoreError,_that.cancellingId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Appointment> items,  int page,  int lastPage,  bool loading,  bool loadingMore,  String? error,  String? loadMoreError,  int? cancellingId)?  $default,) {final _that = this;
switch (_that) {
case _AppointmentsListState() when $default != null:
return $default(_that.items,_that.page,_that.lastPage,_that.loading,_that.loadingMore,_that.error,_that.loadMoreError,_that.cancellingId);case _:
  return null;

}
}

}

/// @nodoc


class _AppointmentsListState extends AppointmentsListState {
  const _AppointmentsListState({ List<Appointment> items = const <Appointment>[], this.page = 0, this.lastPage = 0, this.loading = false, this.loadingMore = false, this.error, this.loadMoreError, this.cancellingId}): _items = items,super._();
  

 final  List<Appointment> _items;
@override@JsonKey() List<Appointment> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  int page;
@override@JsonKey() final  int lastPage;
@override@JsonKey() final  bool loading;
@override@JsonKey() final  bool loadingMore;
@override final  String? error;
@override final  String? loadMoreError;
/// نوبتی که درخواست لغوش در جریان است
@override final  int? cancellingId;

/// Create a copy of AppointmentsListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppointmentsListStateCopyWith<_AppointmentsListState> get copyWith => __$AppointmentsListStateCopyWithImpl<_AppointmentsListState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppointmentsListState&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.page, page) || other.page == page)&&(identical(other.lastPage, lastPage) || other.lastPage == lastPage)&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.loadingMore, loadingMore) || other.loadingMore == loadingMore)&&(identical(other.error, error) || other.error == error)&&(identical(other.loadMoreError, loadMoreError) || other.loadMoreError == loadMoreError)&&(identical(other.cancellingId, cancellingId) || other.cancellingId == cancellingId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),page,lastPage,loading,loadingMore,error,loadMoreError,cancellingId);
}

@override
String toString() {
    return 'AppointmentsListState(items: $items, page: $page, lastPage: $lastPage, loading: $loading, loadingMore: $loadingMore, error: $error, loadMoreError: $loadMoreError, cancellingId: $cancellingId)';
}


}

/// @nodoc
abstract mixin class _$AppointmentsListStateCopyWith<$Res> implements $AppointmentsListStateCopyWith<$Res> {
  factory _$AppointmentsListStateCopyWith(_AppointmentsListState value, $Res Function(_AppointmentsListState) _then) = __$AppointmentsListStateCopyWithImpl;
@override @useResult
$Res call({
 List<Appointment> items, int page, int lastPage, bool loading, bool loadingMore, String? error, String? loadMoreError, int? cancellingId
});




}
/// @nodoc
class __$AppointmentsListStateCopyWithImpl<$Res>
    implements _$AppointmentsListStateCopyWith<$Res> {
  __$AppointmentsListStateCopyWithImpl(this._self, this._then);

  final _AppointmentsListState _self;
  final $Res Function(_AppointmentsListState) _then;

/// Create a copy of AppointmentsListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? page = null,Object? lastPage = null,Object? loading = null,Object? loadingMore = null,Object? error = freezed,Object? loadMoreError = freezed,Object? cancellingId = freezed,}) {
  return _then(_AppointmentsListState(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<Appointment>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,lastPage: null == lastPage ? _self.lastPage : lastPage // ignore: cast_nullable_to_non_nullable
as int,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,loadMoreError: freezed == loadMoreError ? _self.loadMoreError : loadMoreError // ignore: cast_nullable_to_non_nullable
as String?,cancellingId: freezed == cancellingId ? _self.cancellingId : cancellingId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
