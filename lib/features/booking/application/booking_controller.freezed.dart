// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ActiveBooking {

 Appointment get appointment; int get doctorId; String get doctorName; String? get specialty;
/// Create a copy of ActiveBooking
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActiveBookingCopyWith<ActiveBooking> get copyWith => _$ActiveBookingCopyWithImpl<ActiveBooking>(this as ActiveBooking, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ActiveBooking;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActiveBooking&&(identical(other.appointment, _this.appointment) || other.appointment == _this.appointment)&&(identical(other.doctorId, _this.doctorId) || other.doctorId == _this.doctorId)&&(identical(other.doctorName, _this.doctorName) || other.doctorName == _this.doctorName)&&(identical(other.specialty, _this.specialty) || other.specialty == _this.specialty));
}


@override
int get hashCode {
  final _this = this as ActiveBooking;
  return Object.hash(runtimeType,_this.appointment,_this.doctorId,_this.doctorName,_this.specialty);
}

@override
String toString() {
  final _this = this as ActiveBooking;
  return 'ActiveBooking(appointment: ${_this.appointment}, doctorId: ${_this.doctorId}, doctorName: ${_this.doctorName}, specialty: ${_this.specialty})';
}


}

/// @nodoc
abstract mixin class $ActiveBookingCopyWith<$Res>  {
  factory $ActiveBookingCopyWith(ActiveBooking value, $Res Function(ActiveBooking) _then) = _$ActiveBookingCopyWithImpl;
@useResult
$Res call({
 Appointment appointment, int doctorId, String doctorName, String? specialty
});


$AppointmentCopyWith<$Res> get appointment;

}
/// @nodoc
class _$ActiveBookingCopyWithImpl<$Res>
    implements $ActiveBookingCopyWith<$Res> {
  _$ActiveBookingCopyWithImpl(this._self, this._then);

  final ActiveBooking _self;
  final $Res Function(ActiveBooking) _then;

/// Create a copy of ActiveBooking
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? appointment = null,Object? doctorId = null,Object? doctorName = null,Object? specialty = freezed,}) {
  return _then(ActiveBooking(
appointment: null == appointment ? _self.appointment : appointment // ignore: cast_nullable_to_non_nullable
as Appointment,doctorId: null == doctorId ? _self.doctorId : doctorId // ignore: cast_nullable_to_non_nullable
as int,doctorName: null == doctorName ? _self.doctorName : doctorName // ignore: cast_nullable_to_non_nullable
as String,specialty: freezed == specialty ? _self.specialty : specialty // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ActiveBooking
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppointmentCopyWith<$Res> get appointment {
  
  return $AppointmentCopyWith<$Res>(_self.appointment, (value) {
    return _then(_self.copyWith(appointment: value));
  });
}
}


/// Adds pattern-matching-related methods to [ActiveBooking].
extension ActiveBookingPatterns on ActiveBooking {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActiveBooking value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActiveBooking() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActiveBooking value)  $default,){
final _that = this;
switch (_that) {
case _ActiveBooking():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActiveBooking value)?  $default,){
final _that = this;
switch (_that) {
case _ActiveBooking() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Appointment appointment,  int doctorId,  String doctorName,  String? specialty)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActiveBooking() when $default != null:
return $default(_that.appointment,_that.doctorId,_that.doctorName,_that.specialty);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Appointment appointment,  int doctorId,  String doctorName,  String? specialty)  $default,) {final _that = this;
switch (_that) {
case _ActiveBooking():
return $default(_that.appointment,_that.doctorId,_that.doctorName,_that.specialty);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Appointment appointment,  int doctorId,  String doctorName,  String? specialty)?  $default,) {final _that = this;
switch (_that) {
case _ActiveBooking() when $default != null:
return $default(_that.appointment,_that.doctorId,_that.doctorName,_that.specialty);case _:
  return null;

}
}

}

/// @nodoc


class _ActiveBooking implements ActiveBooking {
  const _ActiveBooking({required this.appointment, required this.doctorId, required this.doctorName, this.specialty});
  

@override final  Appointment appointment;
@override final  int doctorId;
@override final  String doctorName;
@override final  String? specialty;

/// Create a copy of ActiveBooking
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActiveBookingCopyWith<_ActiveBooking> get copyWith => __$ActiveBookingCopyWithImpl<_ActiveBooking>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActiveBooking&&(identical(other.appointment, appointment) || other.appointment == appointment)&&(identical(other.doctorId, doctorId) || other.doctorId == doctorId)&&(identical(other.doctorName, doctorName) || other.doctorName == doctorName)&&(identical(other.specialty, specialty) || other.specialty == specialty));
}


@override
int get hashCode {
    return Object.hash(runtimeType,appointment,doctorId,doctorName,specialty);
}

@override
String toString() {
    return 'ActiveBooking(appointment: $appointment, doctorId: $doctorId, doctorName: $doctorName, specialty: $specialty)';
}


}

/// @nodoc
abstract mixin class _$ActiveBookingCopyWith<$Res> implements $ActiveBookingCopyWith<$Res> {
  factory _$ActiveBookingCopyWith(_ActiveBooking value, $Res Function(_ActiveBooking) _then) = __$ActiveBookingCopyWithImpl;
@override @useResult
$Res call({
 Appointment appointment, int doctorId, String doctorName, String? specialty
});


@override $AppointmentCopyWith<$Res> get appointment;

}
/// @nodoc
class __$ActiveBookingCopyWithImpl<$Res>
    implements _$ActiveBookingCopyWith<$Res> {
  __$ActiveBookingCopyWithImpl(this._self, this._then);

  final _ActiveBooking _self;
  final $Res Function(_ActiveBooking) _then;

/// Create a copy of ActiveBooking
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? appointment = null,Object? doctorId = null,Object? doctorName = null,Object? specialty = freezed,}) {
  return _then(_ActiveBooking(
appointment: null == appointment ? _self.appointment : appointment // ignore: cast_nullable_to_non_nullable
as Appointment,doctorId: null == doctorId ? _self.doctorId : doctorId // ignore: cast_nullable_to_non_nullable
as int,doctorName: null == doctorName ? _self.doctorName : doctorName // ignore: cast_nullable_to_non_nullable
as String,specialty: freezed == specialty ? _self.specialty : specialty // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ActiveBooking
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppointmentCopyWith<$Res> get appointment {
  
  return $AppointmentCopyWith<$Res>(_self.appointment, (value) {
    return _then(_self.copyWith(appointment: value));
  });
}
}

/// @nodoc
mixin _$BookingState {

 ActiveBooking? get active; bool get busy; String? get error;/// سرور گفته مهلت hold تمام شده (`HOLD_EXPIRED`)
 bool get holdExpired;
/// Create a copy of BookingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingStateCopyWith<BookingState> get copyWith => _$BookingStateCopyWithImpl<BookingState>(this as BookingState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BookingState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingState&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.holdExpired, _this.holdExpired) || other.holdExpired == _this.holdExpired));
}


@override
int get hashCode {
  final _this = this as BookingState;
  return Object.hash(runtimeType,_this.active,_this.busy,_this.error,_this.holdExpired);
}

@override
String toString() {
  final _this = this as BookingState;
  return 'BookingState(active: ${_this.active}, busy: ${_this.busy}, error: ${_this.error}, holdExpired: ${_this.holdExpired})';
}


}

/// @nodoc
abstract mixin class $BookingStateCopyWith<$Res>  {
  factory $BookingStateCopyWith(BookingState value, $Res Function(BookingState) _then) = _$BookingStateCopyWithImpl;
@useResult
$Res call({
 ActiveBooking? active, bool busy, String? error, bool holdExpired
});


$ActiveBookingCopyWith<$Res>? get active;

}
/// @nodoc
class _$BookingStateCopyWithImpl<$Res>
    implements $BookingStateCopyWith<$Res> {
  _$BookingStateCopyWithImpl(this._self, this._then);

  final BookingState _self;
  final $Res Function(BookingState) _then;

/// Create a copy of BookingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? active = freezed,Object? busy = null,Object? error = freezed,Object? holdExpired = null,}) {
  return _then(BookingState(
active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as ActiveBooking?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,holdExpired: null == holdExpired ? _self.holdExpired : holdExpired // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of BookingState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActiveBookingCopyWith<$Res>? get active {
    if (_self.active == null) {
    return null;
  }

  return $ActiveBookingCopyWith<$Res>(_self.active!, (value) {
    return _then(_self.copyWith(active: value));
  });
}
}


/// Adds pattern-matching-related methods to [BookingState].
extension BookingStatePatterns on BookingState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingState value)  $default,){
final _that = this;
switch (_that) {
case _BookingState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingState value)?  $default,){
final _that = this;
switch (_that) {
case _BookingState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ActiveBooking? active,  bool busy,  String? error,  bool holdExpired)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingState() when $default != null:
return $default(_that.active,_that.busy,_that.error,_that.holdExpired);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ActiveBooking? active,  bool busy,  String? error,  bool holdExpired)  $default,) {final _that = this;
switch (_that) {
case _BookingState():
return $default(_that.active,_that.busy,_that.error,_that.holdExpired);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ActiveBooking? active,  bool busy,  String? error,  bool holdExpired)?  $default,) {final _that = this;
switch (_that) {
case _BookingState() when $default != null:
return $default(_that.active,_that.busy,_that.error,_that.holdExpired);case _:
  return null;

}
}

}

/// @nodoc


class _BookingState extends BookingState {
  const _BookingState({this.active, this.busy = false, this.error, this.holdExpired = false}): super._();
  

@override final  ActiveBooking? active;
@override@JsonKey() final  bool busy;
@override final  String? error;
/// سرور گفته مهلت hold تمام شده (`HOLD_EXPIRED`)
@override@JsonKey() final  bool holdExpired;

/// Create a copy of BookingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingStateCopyWith<_BookingState> get copyWith => __$BookingStateCopyWithImpl<_BookingState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingState&&(identical(other.active, active) || other.active == active)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.error, error) || other.error == error)&&(identical(other.holdExpired, holdExpired) || other.holdExpired == holdExpired));
}


@override
int get hashCode {
    return Object.hash(runtimeType,active,busy,error,holdExpired);
}

@override
String toString() {
    return 'BookingState(active: $active, busy: $busy, error: $error, holdExpired: $holdExpired)';
}


}

/// @nodoc
abstract mixin class _$BookingStateCopyWith<$Res> implements $BookingStateCopyWith<$Res> {
  factory _$BookingStateCopyWith(_BookingState value, $Res Function(_BookingState) _then) = __$BookingStateCopyWithImpl;
@override @useResult
$Res call({
 ActiveBooking? active, bool busy, String? error, bool holdExpired
});


@override $ActiveBookingCopyWith<$Res>? get active;

}
/// @nodoc
class __$BookingStateCopyWithImpl<$Res>
    implements _$BookingStateCopyWith<$Res> {
  __$BookingStateCopyWithImpl(this._self, this._then);

  final _BookingState _self;
  final $Res Function(_BookingState) _then;

/// Create a copy of BookingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? active = freezed,Object? busy = null,Object? error = freezed,Object? holdExpired = null,}) {
  return _then(_BookingState(
active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as ActiveBooking?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,holdExpired: null == holdExpired ? _self.holdExpired : holdExpired // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of BookingState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActiveBookingCopyWith<$Res>? get active {
    if (_self.active == null) {
    return null;
  }

  return $ActiveBookingCopyWith<$Res>(_self.active!, (value) {
    return _then(_self.copyWith(active: value));
  });
}
}

// dart format on
