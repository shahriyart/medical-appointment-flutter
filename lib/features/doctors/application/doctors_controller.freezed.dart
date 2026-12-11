// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'doctors_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DoctorsListState {

 List<Doctor> get items; int get page; int get lastPage;/// بارگذاری صفحه‌ی اول (یا refresh)
 bool get loading; bool get loadingMore;/// خطای صفحه‌ی اول
 String? get error;/// خطای صفحه‌های بعدی
 String? get loadMoreError;/// فیلتر نام؛ null یعنی بدون فیلتر
 String? get query; String? get specialty;
/// Create a copy of DoctorsListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DoctorsListStateCopyWith<DoctorsListState> get copyWith => _$DoctorsListStateCopyWithImpl<DoctorsListState>(this as DoctorsListState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DoctorsListState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DoctorsListState&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.lastPage, _this.lastPage) || other.lastPage == _this.lastPage)&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&(identical(other.loadingMore, _this.loadingMore) || other.loadingMore == _this.loadingMore)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.loadMoreError, _this.loadMoreError) || other.loadMoreError == _this.loadMoreError)&&(identical(other.query, _this.query) || other.query == _this.query)&&(identical(other.specialty, _this.specialty) || other.specialty == _this.specialty));
}


@override
int get hashCode {
  final _this = this as DoctorsListState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.page,_this.lastPage,_this.loading,_this.loadingMore,_this.error,_this.loadMoreError,_this.query,_this.specialty);
}

@override
String toString() {
  final _this = this as DoctorsListState;
  return 'DoctorsListState(items: ${_this.items}, page: ${_this.page}, lastPage: ${_this.lastPage}, loading: ${_this.loading}, loadingMore: ${_this.loadingMore}, error: ${_this.error}, loadMoreError: ${_this.loadMoreError}, query: ${_this.query}, specialty: ${_this.specialty})';
}


}

/// @nodoc
abstract mixin class $DoctorsListStateCopyWith<$Res>  {
  factory $DoctorsListStateCopyWith(DoctorsListState value, $Res Function(DoctorsListState) _then) = _$DoctorsListStateCopyWithImpl;
@useResult
$Res call({
 List<Doctor> items, int page, int lastPage, bool loading, bool loadingMore, String? error, String? loadMoreError, String? query, String? specialty
});




}
/// @nodoc
class _$DoctorsListStateCopyWithImpl<$Res>
    implements $DoctorsListStateCopyWith<$Res> {
  _$DoctorsListStateCopyWithImpl(this._self, this._then);

  final DoctorsListState _self;
  final $Res Function(DoctorsListState) _then;

/// Create a copy of DoctorsListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? page = null,Object? lastPage = null,Object? loading = null,Object? loadingMore = null,Object? error = freezed,Object? loadMoreError = freezed,Object? query = freezed,Object? specialty = freezed,}) {
  return _then(DoctorsListState(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<Doctor>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,lastPage: null == lastPage ? _self.lastPage : lastPage // ignore: cast_nullable_to_non_nullable
as int,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,loadMoreError: freezed == loadMoreError ? _self.loadMoreError : loadMoreError // ignore: cast_nullable_to_non_nullable
as String?,query: freezed == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String?,specialty: freezed == specialty ? _self.specialty : specialty // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DoctorsListState].
extension DoctorsListStatePatterns on DoctorsListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DoctorsListState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DoctorsListState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DoctorsListState value)  $default,){
final _that = this;
switch (_that) {
case _DoctorsListState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DoctorsListState value)?  $default,){
final _that = this;
switch (_that) {
case _DoctorsListState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Doctor> items,  int page,  int lastPage,  bool loading,  bool loadingMore,  String? error,  String? loadMoreError,  String? query,  String? specialty)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DoctorsListState() when $default != null:
return $default(_that.items,_that.page,_that.lastPage,_that.loading,_that.loadingMore,_that.error,_that.loadMoreError,_that.query,_that.specialty);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Doctor> items,  int page,  int lastPage,  bool loading,  bool loadingMore,  String? error,  String? loadMoreError,  String? query,  String? specialty)  $default,) {final _that = this;
switch (_that) {
case _DoctorsListState():
return $default(_that.items,_that.page,_that.lastPage,_that.loading,_that.loadingMore,_that.error,_that.loadMoreError,_that.query,_that.specialty);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Doctor> items,  int page,  int lastPage,  bool loading,  bool loadingMore,  String? error,  String? loadMoreError,  String? query,  String? specialty)?  $default,) {final _that = this;
switch (_that) {
case _DoctorsListState() when $default != null:
return $default(_that.items,_that.page,_that.lastPage,_that.loading,_that.loadingMore,_that.error,_that.loadMoreError,_that.query,_that.specialty);case _:
  return null;

}
}

}

/// @nodoc


class _DoctorsListState extends DoctorsListState {
  const _DoctorsListState({ List<Doctor> items = const <Doctor>[], this.page = 0, this.lastPage = 0, this.loading = false, this.loadingMore = false, this.error, this.loadMoreError, this.query, this.specialty}): _items = items,super._();
  

 final  List<Doctor> _items;
@override@JsonKey() List<Doctor> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  int page;
@override@JsonKey() final  int lastPage;
/// بارگذاری صفحه‌ی اول (یا refresh)
@override@JsonKey() final  bool loading;
@override@JsonKey() final  bool loadingMore;
/// خطای صفحه‌ی اول
@override final  String? error;
/// خطای صفحه‌های بعدی
@override final  String? loadMoreError;
/// فیلتر نام؛ null یعنی بدون فیلتر
@override final  String? query;
@override final  String? specialty;

/// Create a copy of DoctorsListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DoctorsListStateCopyWith<_DoctorsListState> get copyWith => __$DoctorsListStateCopyWithImpl<_DoctorsListState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DoctorsListState&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.page, page) || other.page == page)&&(identical(other.lastPage, lastPage) || other.lastPage == lastPage)&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.loadingMore, loadingMore) || other.loadingMore == loadingMore)&&(identical(other.error, error) || other.error == error)&&(identical(other.loadMoreError, loadMoreError) || other.loadMoreError == loadMoreError)&&(identical(other.query, query) || other.query == query)&&(identical(other.specialty, specialty) || other.specialty == specialty));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),page,lastPage,loading,loadingMore,error,loadMoreError,query,specialty);
}

@override
String toString() {
    return 'DoctorsListState(items: $items, page: $page, lastPage: $lastPage, loading: $loading, loadingMore: $loadingMore, error: $error, loadMoreError: $loadMoreError, query: $query, specialty: $specialty)';
}


}

/// @nodoc
abstract mixin class _$DoctorsListStateCopyWith<$Res> implements $DoctorsListStateCopyWith<$Res> {
  factory _$DoctorsListStateCopyWith(_DoctorsListState value, $Res Function(_DoctorsListState) _then) = __$DoctorsListStateCopyWithImpl;
@override @useResult
$Res call({
 List<Doctor> items, int page, int lastPage, bool loading, bool loadingMore, String? error, String? loadMoreError, String? query, String? specialty
});




}
/// @nodoc
class __$DoctorsListStateCopyWithImpl<$Res>
    implements _$DoctorsListStateCopyWith<$Res> {
  __$DoctorsListStateCopyWithImpl(this._self, this._then);

  final _DoctorsListState _self;
  final $Res Function(_DoctorsListState) _then;

/// Create a copy of DoctorsListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? page = null,Object? lastPage = null,Object? loading = null,Object? loadingMore = null,Object? error = freezed,Object? loadMoreError = freezed,Object? query = freezed,Object? specialty = freezed,}) {
  return _then(_DoctorsListState(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<Doctor>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,lastPage: null == lastPage ? _self.lastPage : lastPage // ignore: cast_nullable_to_non_nullable
as int,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,loadMoreError: freezed == loadMoreError ? _self.loadMoreError : loadMoreError // ignore: cast_nullable_to_non_nullable
as String?,query: freezed == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String?,specialty: freezed == specialty ? _self.specialty : specialty // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
