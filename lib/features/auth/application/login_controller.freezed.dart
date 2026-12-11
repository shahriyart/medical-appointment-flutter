// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LoginState {

 LoginStep get step; String get phone; bool get busy; String? get error;/// ثانیه تا امکان ارسال دوباره
 int get resendIn;/// ثانیه تا انقضای کد؛ null یعنی نامشخص
 int? get expiresIn;/// ثانیه تا امکان تأیید دوباره (بعد از 429)
 int get verifyBlockedIn;
/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginStateCopyWith<LoginState> get copyWith => _$LoginStateCopyWithImpl<LoginState>(this as LoginState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LoginState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginState&&(identical(other.step, _this.step) || other.step == _this.step)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.resendIn, _this.resendIn) || other.resendIn == _this.resendIn)&&(identical(other.expiresIn, _this.expiresIn) || other.expiresIn == _this.expiresIn)&&(identical(other.verifyBlockedIn, _this.verifyBlockedIn) || other.verifyBlockedIn == _this.verifyBlockedIn));
}


@override
int get hashCode {
  final _this = this as LoginState;
  return Object.hash(runtimeType,_this.step,_this.phone,_this.busy,_this.error,_this.resendIn,_this.expiresIn,_this.verifyBlockedIn);
}

@override
String toString() {
  final _this = this as LoginState;
  return 'LoginState(step: ${_this.step}, phone: ${_this.phone}, busy: ${_this.busy}, error: ${_this.error}, resendIn: ${_this.resendIn}, expiresIn: ${_this.expiresIn}, verifyBlockedIn: ${_this.verifyBlockedIn})';
}


}

/// @nodoc
abstract mixin class $LoginStateCopyWith<$Res>  {
  factory $LoginStateCopyWith(LoginState value, $Res Function(LoginState) _then) = _$LoginStateCopyWithImpl;
@useResult
$Res call({
 LoginStep step, String phone, bool busy, String? error, int resendIn, int? expiresIn, int verifyBlockedIn
});




}
/// @nodoc
class _$LoginStateCopyWithImpl<$Res>
    implements $LoginStateCopyWith<$Res> {
  _$LoginStateCopyWithImpl(this._self, this._then);

  final LoginState _self;
  final $Res Function(LoginState) _then;

/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? step = null,Object? phone = null,Object? busy = null,Object? error = freezed,Object? resendIn = null,Object? expiresIn = freezed,Object? verifyBlockedIn = null,}) {
  return _then(LoginState(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as LoginStep,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,resendIn: null == resendIn ? _self.resendIn : resendIn // ignore: cast_nullable_to_non_nullable
as int,expiresIn: freezed == expiresIn ? _self.expiresIn : expiresIn // ignore: cast_nullable_to_non_nullable
as int?,verifyBlockedIn: null == verifyBlockedIn ? _self.verifyBlockedIn : verifyBlockedIn // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [LoginState].
extension LoginStatePatterns on LoginState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LoginState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoginState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LoginState value)  $default,){
final _that = this;
switch (_that) {
case _LoginState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LoginState value)?  $default,){
final _that = this;
switch (_that) {
case _LoginState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LoginStep step,  String phone,  bool busy,  String? error,  int resendIn,  int? expiresIn,  int verifyBlockedIn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoginState() when $default != null:
return $default(_that.step,_that.phone,_that.busy,_that.error,_that.resendIn,_that.expiresIn,_that.verifyBlockedIn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LoginStep step,  String phone,  bool busy,  String? error,  int resendIn,  int? expiresIn,  int verifyBlockedIn)  $default,) {final _that = this;
switch (_that) {
case _LoginState():
return $default(_that.step,_that.phone,_that.busy,_that.error,_that.resendIn,_that.expiresIn,_that.verifyBlockedIn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LoginStep step,  String phone,  bool busy,  String? error,  int resendIn,  int? expiresIn,  int verifyBlockedIn)?  $default,) {final _that = this;
switch (_that) {
case _LoginState() when $default != null:
return $default(_that.step,_that.phone,_that.busy,_that.error,_that.resendIn,_that.expiresIn,_that.verifyBlockedIn);case _:
  return null;

}
}

}

/// @nodoc


class _LoginState extends LoginState {
  const _LoginState({this.step = LoginStep.phone, this.phone = '', this.busy = false, this.error, this.resendIn = 0, this.expiresIn, this.verifyBlockedIn = 0}): super._();
  

@override@JsonKey() final  LoginStep step;
@override@JsonKey() final  String phone;
@override@JsonKey() final  bool busy;
@override final  String? error;
/// ثانیه تا امکان ارسال دوباره
@override@JsonKey() final  int resendIn;
/// ثانیه تا انقضای کد؛ null یعنی نامشخص
@override final  int? expiresIn;
/// ثانیه تا امکان تأیید دوباره (بعد از 429)
@override@JsonKey() final  int verifyBlockedIn;

/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoginStateCopyWith<_LoginState> get copyWith => __$LoginStateCopyWithImpl<_LoginState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoginState&&(identical(other.step, step) || other.step == step)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.error, error) || other.error == error)&&(identical(other.resendIn, resendIn) || other.resendIn == resendIn)&&(identical(other.expiresIn, expiresIn) || other.expiresIn == expiresIn)&&(identical(other.verifyBlockedIn, verifyBlockedIn) || other.verifyBlockedIn == verifyBlockedIn));
}


@override
int get hashCode {
    return Object.hash(runtimeType,step,phone,busy,error,resendIn,expiresIn,verifyBlockedIn);
}

@override
String toString() {
    return 'LoginState(step: $step, phone: $phone, busy: $busy, error: $error, resendIn: $resendIn, expiresIn: $expiresIn, verifyBlockedIn: $verifyBlockedIn)';
}


}

/// @nodoc
abstract mixin class _$LoginStateCopyWith<$Res> implements $LoginStateCopyWith<$Res> {
  factory _$LoginStateCopyWith(_LoginState value, $Res Function(_LoginState) _then) = __$LoginStateCopyWithImpl;
@override @useResult
$Res call({
 LoginStep step, String phone, bool busy, String? error, int resendIn, int? expiresIn, int verifyBlockedIn
});




}
/// @nodoc
class __$LoginStateCopyWithImpl<$Res>
    implements _$LoginStateCopyWith<$Res> {
  __$LoginStateCopyWithImpl(this._self, this._then);

  final _LoginState _self;
  final $Res Function(_LoginState) _then;

/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? step = null,Object? phone = null,Object? busy = null,Object? error = freezed,Object? resendIn = null,Object? expiresIn = freezed,Object? verifyBlockedIn = null,}) {
  return _then(_LoginState(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as LoginStep,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,resendIn: null == resendIn ? _self.resendIn : resendIn // ignore: cast_nullable_to_non_nullable
as int,expiresIn: freezed == expiresIn ? _self.expiresIn : expiresIn // ignore: cast_nullable_to_non_nullable
as int?,verifyBlockedIn: null == verifyBlockedIn ? _self.verifyBlockedIn : verifyBlockedIn // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
