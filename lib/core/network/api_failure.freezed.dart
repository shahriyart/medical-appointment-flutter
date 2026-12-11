// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'api_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ApiFailure {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ApiFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ApiFailure()';
}


}

/// @nodoc
class $ApiFailureCopyWith<$Res>  {
$ApiFailureCopyWith(ApiFailure _, $Res Function(ApiFailure) __);
}


/// Adds pattern-matching-related methods to [ApiFailure].
extension ApiFailurePatterns on ApiFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( NetworkFailure value)?  network,TResult Function( UnauthorizedFailure value)?  unauthorized,TResult Function( ValidationFailure value)?  validation,TResult Function( RateLimitedFailure value)?  rateLimited,TResult Function( SmsFailure value)?  smsFailed,TResult Function( ServerFailure value)?  server,required TResult orElse(),}){
final _that = this;
switch (_that) {
case NetworkFailure() when network != null:
return network(_that);case UnauthorizedFailure() when unauthorized != null:
return unauthorized(_that);case ValidationFailure() when validation != null:
return validation(_that);case RateLimitedFailure() when rateLimited != null:
return rateLimited(_that);case SmsFailure() when smsFailed != null:
return smsFailed(_that);case ServerFailure() when server != null:
return server(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( NetworkFailure value)  network,required TResult Function( UnauthorizedFailure value)  unauthorized,required TResult Function( ValidationFailure value)  validation,required TResult Function( RateLimitedFailure value)  rateLimited,required TResult Function( SmsFailure value)  smsFailed,required TResult Function( ServerFailure value)  server,}){
final _that = this;
switch (_that) {
case NetworkFailure():
return network(_that);case UnauthorizedFailure():
return unauthorized(_that);case ValidationFailure():
return validation(_that);case RateLimitedFailure():
return rateLimited(_that);case SmsFailure():
return smsFailed(_that);case ServerFailure():
return server(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( NetworkFailure value)?  network,TResult? Function( UnauthorizedFailure value)?  unauthorized,TResult? Function( ValidationFailure value)?  validation,TResult? Function( RateLimitedFailure value)?  rateLimited,TResult? Function( SmsFailure value)?  smsFailed,TResult? Function( ServerFailure value)?  server,}){
final _that = this;
switch (_that) {
case NetworkFailure() when network != null:
return network(_that);case UnauthorizedFailure() when unauthorized != null:
return unauthorized(_that);case ValidationFailure() when validation != null:
return validation(_that);case RateLimitedFailure() when rateLimited != null:
return rateLimited(_that);case SmsFailure() when smsFailed != null:
return smsFailed(_that);case ServerFailure() when server != null:
return server(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  network,TResult Function()?  unauthorized,TResult Function( Map<String, List<String>> errors)?  validation,TResult Function( int retryAfter,  String serverMessage)?  rateLimited,TResult Function( String serverMessage)?  smsFailed,TResult Function( int? status,  String serverMessage,  String? code)?  server,required TResult orElse(),}) {final _that = this;
switch (_that) {
case NetworkFailure() when network != null:
return network();case UnauthorizedFailure() when unauthorized != null:
return unauthorized();case ValidationFailure() when validation != null:
return validation(_that.errors);case RateLimitedFailure() when rateLimited != null:
return rateLimited(_that.retryAfter,_that.serverMessage);case SmsFailure() when smsFailed != null:
return smsFailed(_that.serverMessage);case ServerFailure() when server != null:
return server(_that.status,_that.serverMessage,_that.code);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  network,required TResult Function()  unauthorized,required TResult Function( Map<String, List<String>> errors)  validation,required TResult Function( int retryAfter,  String serverMessage)  rateLimited,required TResult Function( String serverMessage)  smsFailed,required TResult Function( int? status,  String serverMessage,  String? code)  server,}) {final _that = this;
switch (_that) {
case NetworkFailure():
return network();case UnauthorizedFailure():
return unauthorized();case ValidationFailure():
return validation(_that.errors);case RateLimitedFailure():
return rateLimited(_that.retryAfter,_that.serverMessage);case SmsFailure():
return smsFailed(_that.serverMessage);case ServerFailure():
return server(_that.status,_that.serverMessage,_that.code);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  network,TResult? Function()?  unauthorized,TResult? Function( Map<String, List<String>> errors)?  validation,TResult? Function( int retryAfter,  String serverMessage)?  rateLimited,TResult? Function( String serverMessage)?  smsFailed,TResult? Function( int? status,  String serverMessage,  String? code)?  server,}) {final _that = this;
switch (_that) {
case NetworkFailure() when network != null:
return network();case UnauthorizedFailure() when unauthorized != null:
return unauthorized();case ValidationFailure() when validation != null:
return validation(_that.errors);case RateLimitedFailure() when rateLimited != null:
return rateLimited(_that.retryAfter,_that.serverMessage);case SmsFailure() when smsFailed != null:
return smsFailed(_that.serverMessage);case ServerFailure() when server != null:
return server(_that.status,_that.serverMessage,_that.code);case _:
  return null;

}
}

}

/// @nodoc


class NetworkFailure extends ApiFailure {
  const NetworkFailure(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NetworkFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ApiFailure.network()';
}


}




/// @nodoc


class UnauthorizedFailure extends ApiFailure {
  const UnauthorizedFailure(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UnauthorizedFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ApiFailure.unauthorized()';
}


}




/// @nodoc


class ValidationFailure extends ApiFailure {
  const ValidationFailure( Map<String, List<String>> errors): _errors = errors,super._();
  

 final  Map<String, List<String>> _errors;
 Map<String, List<String>> get errors {
  if (_errors is EqualUnmodifiableMapView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_errors);
}


/// Create a copy of ApiFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ValidationFailureCopyWith<ValidationFailure> get copyWith => _$ValidationFailureCopyWithImpl<ValidationFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ValidationFailure&&const DeepCollectionEquality().equals(other.errors, _errors));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_errors));
}

@override
String toString() {
    return 'ApiFailure.validation(errors: $errors)';
}


}

/// @nodoc
abstract mixin class $ValidationFailureCopyWith<$Res> implements $ApiFailureCopyWith<$Res> {
  factory $ValidationFailureCopyWith(ValidationFailure value, $Res Function(ValidationFailure) _then) = _$ValidationFailureCopyWithImpl;
@useResult
$Res call({
 Map<String, List<String>> errors
});




}
/// @nodoc
class _$ValidationFailureCopyWithImpl<$Res>
    implements $ValidationFailureCopyWith<$Res> {
  _$ValidationFailureCopyWithImpl(this._self, this._then);

  final ValidationFailure _self;
  final $Res Function(ValidationFailure) _then;

/// Create a copy of ApiFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? errors = null,}) {
  return _then(ValidationFailure(
null == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as Map<String, List<String>>,
  ));
}


}

/// @nodoc


class RateLimitedFailure extends ApiFailure {
  const RateLimitedFailure(this.retryAfter, this.serverMessage): super._();
  

 final  int retryAfter;
 final  String serverMessage;

/// Create a copy of ApiFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RateLimitedFailureCopyWith<RateLimitedFailure> get copyWith => _$RateLimitedFailureCopyWithImpl<RateLimitedFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RateLimitedFailure&&(identical(other.retryAfter, retryAfter) || other.retryAfter == retryAfter)&&(identical(other.serverMessage, serverMessage) || other.serverMessage == serverMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,retryAfter,serverMessage);
}

@override
String toString() {
    return 'ApiFailure.rateLimited(retryAfter: $retryAfter, serverMessage: $serverMessage)';
}


}

/// @nodoc
abstract mixin class $RateLimitedFailureCopyWith<$Res> implements $ApiFailureCopyWith<$Res> {
  factory $RateLimitedFailureCopyWith(RateLimitedFailure value, $Res Function(RateLimitedFailure) _then) = _$RateLimitedFailureCopyWithImpl;
@useResult
$Res call({
 int retryAfter, String serverMessage
});




}
/// @nodoc
class _$RateLimitedFailureCopyWithImpl<$Res>
    implements $RateLimitedFailureCopyWith<$Res> {
  _$RateLimitedFailureCopyWithImpl(this._self, this._then);

  final RateLimitedFailure _self;
  final $Res Function(RateLimitedFailure) _then;

/// Create a copy of ApiFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? retryAfter = null,Object? serverMessage = null,}) {
  return _then(RateLimitedFailure(
null == retryAfter ? _self.retryAfter : retryAfter // ignore: cast_nullable_to_non_nullable
as int,null == serverMessage ? _self.serverMessage : serverMessage // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SmsFailure extends ApiFailure {
  const SmsFailure(this.serverMessage): super._();
  

 final  String serverMessage;

/// Create a copy of ApiFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SmsFailureCopyWith<SmsFailure> get copyWith => _$SmsFailureCopyWithImpl<SmsFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SmsFailure&&(identical(other.serverMessage, serverMessage) || other.serverMessage == serverMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,serverMessage);
}

@override
String toString() {
    return 'ApiFailure.smsFailed(serverMessage: $serverMessage)';
}


}

/// @nodoc
abstract mixin class $SmsFailureCopyWith<$Res> implements $ApiFailureCopyWith<$Res> {
  factory $SmsFailureCopyWith(SmsFailure value, $Res Function(SmsFailure) _then) = _$SmsFailureCopyWithImpl;
@useResult
$Res call({
 String serverMessage
});




}
/// @nodoc
class _$SmsFailureCopyWithImpl<$Res>
    implements $SmsFailureCopyWith<$Res> {
  _$SmsFailureCopyWithImpl(this._self, this._then);

  final SmsFailure _self;
  final $Res Function(SmsFailure) _then;

/// Create a copy of ApiFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? serverMessage = null,}) {
  return _then(SmsFailure(
null == serverMessage ? _self.serverMessage : serverMessage // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ServerFailure extends ApiFailure {
  const ServerFailure(this.status, this.serverMessage, {this.code}): super._();
  

 final  int? status;
 final  String serverMessage;
 final  String? code;

/// Create a copy of ApiFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServerFailureCopyWith<ServerFailure> get copyWith => _$ServerFailureCopyWithImpl<ServerFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerFailure&&(identical(other.status, status) || other.status == status)&&(identical(other.serverMessage, serverMessage) || other.serverMessage == serverMessage)&&(identical(other.code, code) || other.code == code));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,serverMessage,code);
}

@override
String toString() {
    return 'ApiFailure.server(status: $status, serverMessage: $serverMessage, code: $code)';
}


}

/// @nodoc
abstract mixin class $ServerFailureCopyWith<$Res> implements $ApiFailureCopyWith<$Res> {
  factory $ServerFailureCopyWith(ServerFailure value, $Res Function(ServerFailure) _then) = _$ServerFailureCopyWithImpl;
@useResult
$Res call({
 int? status, String serverMessage, String? code
});




}
/// @nodoc
class _$ServerFailureCopyWithImpl<$Res>
    implements $ServerFailureCopyWith<$Res> {
  _$ServerFailureCopyWithImpl(this._self, this._then);

  final ServerFailure _self;
  final $Res Function(ServerFailure) _then;

/// Create a copy of ApiFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? status = freezed,Object? serverMessage = null,Object? code = freezed,}) {
  return _then(ServerFailure(
freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as int?,null == serverMessage ? _self.serverMessage : serverMessage // ignore: cast_nullable_to_non_nullable
as String,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
