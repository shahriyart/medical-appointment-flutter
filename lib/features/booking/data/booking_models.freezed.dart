// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Slot {

/// تاریخ میلادی به وقت کلینیک
 String get date;/// همان رشته‌ی سرور؛ بدون تغییر به `hold` فرستاده می‌شود
 String get startsAt; String get endsAt; int get durationMinutes;
/// Create a copy of Slot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SlotCopyWith<Slot> get copyWith => _$SlotCopyWithImpl<Slot>(this as Slot, _$identity);

  /// Serializes this Slot to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Slot;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Slot&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt)&&(identical(other.durationMinutes, _this.durationMinutes) || other.durationMinutes == _this.durationMinutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Slot;
  return Object.hash(runtimeType,_this.date,_this.startsAt,_this.endsAt,_this.durationMinutes);
}

@override
String toString() {
  final _this = this as Slot;
  return 'Slot(date: ${_this.date}, startsAt: ${_this.startsAt}, endsAt: ${_this.endsAt}, durationMinutes: ${_this.durationMinutes})';
}


}

/// @nodoc
abstract mixin class $SlotCopyWith<$Res>  {
  factory $SlotCopyWith(Slot value, $Res Function(Slot) _then) = _$SlotCopyWithImpl;
@useResult
$Res call({
 String date, String startsAt, String endsAt, int durationMinutes
});




}
/// @nodoc
class _$SlotCopyWithImpl<$Res>
    implements $SlotCopyWith<$Res> {
  _$SlotCopyWithImpl(this._self, this._then);

  final Slot _self;
  final $Res Function(Slot) _then;

/// Create a copy of Slot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? startsAt = null,Object? endsAt = null,Object? durationMinutes = null,}) {
  return _then(Slot(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Slot].
extension SlotPatterns on Slot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Slot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Slot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Slot value)  $default,){
final _that = this;
switch (_that) {
case _Slot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Slot value)?  $default,){
final _that = this;
switch (_that) {
case _Slot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date,  String startsAt,  String endsAt,  int durationMinutes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Slot() when $default != null:
return $default(_that.date,_that.startsAt,_that.endsAt,_that.durationMinutes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date,  String startsAt,  String endsAt,  int durationMinutes)  $default,) {final _that = this;
switch (_that) {
case _Slot():
return $default(_that.date,_that.startsAt,_that.endsAt,_that.durationMinutes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date,  String startsAt,  String endsAt,  int durationMinutes)?  $default,) {final _that = this;
switch (_that) {
case _Slot() when $default != null:
return $default(_that.date,_that.startsAt,_that.endsAt,_that.durationMinutes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Slot implements Slot {
  const _Slot({required this.date, required this.startsAt, required this.endsAt, required this.durationMinutes});
  factory _Slot.fromJson(Map<String, dynamic> json) => _$SlotFromJson(json);

/// تاریخ میلادی به وقت کلینیک
@override final  String date;
/// همان رشته‌ی سرور؛ بدون تغییر به `hold` فرستاده می‌شود
@override final  String startsAt;
@override final  String endsAt;
@override final  int durationMinutes;

/// Create a copy of Slot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SlotCopyWith<_Slot> get copyWith => __$SlotCopyWithImpl<_Slot>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SlotToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Slot&&(identical(other.date, date) || other.date == date)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,startsAt,endsAt,durationMinutes);
}

@override
String toString() {
    return 'Slot(date: $date, startsAt: $startsAt, endsAt: $endsAt, durationMinutes: $durationMinutes)';
}


}

/// @nodoc
abstract mixin class _$SlotCopyWith<$Res> implements $SlotCopyWith<$Res> {
  factory _$SlotCopyWith(_Slot value, $Res Function(_Slot) _then) = __$SlotCopyWithImpl;
@override @useResult
$Res call({
 String date, String startsAt, String endsAt, int durationMinutes
});




}
/// @nodoc
class __$SlotCopyWithImpl<$Res>
    implements _$SlotCopyWith<$Res> {
  __$SlotCopyWithImpl(this._self, this._then);

  final _Slot _self;
  final $Res Function(_Slot) _then;

/// Create a copy of Slot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? startsAt = null,Object? endsAt = null,Object? durationMinutes = null,}) {
  return _then(_Slot(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$Appointment {

 int get id;/// pending | confirmed | cancelled | completed | no_show
 String get status; String get startsAt; String get endsAt;/// فقط در pending
 DateTime? get holdExpiresAt; DateTime? get cancelledAt;/// فقط در `GET /appointments/mine`
 AppointmentDoctor? get doctor;
/// Create a copy of Appointment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppointmentCopyWith<Appointment> get copyWith => _$AppointmentCopyWithImpl<Appointment>(this as Appointment, _$identity);

  /// Serializes this Appointment to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Appointment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Appointment&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt)&&(identical(other.holdExpiresAt, _this.holdExpiresAt) || other.holdExpiresAt == _this.holdExpiresAt)&&(identical(other.cancelledAt, _this.cancelledAt) || other.cancelledAt == _this.cancelledAt)&&(identical(other.doctor, _this.doctor) || other.doctor == _this.doctor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Appointment;
  return Object.hash(runtimeType,_this.id,_this.status,_this.startsAt,_this.endsAt,_this.holdExpiresAt,_this.cancelledAt,_this.doctor);
}

@override
String toString() {
  final _this = this as Appointment;
  return 'Appointment(id: ${_this.id}, status: ${_this.status}, startsAt: ${_this.startsAt}, endsAt: ${_this.endsAt}, holdExpiresAt: ${_this.holdExpiresAt}, cancelledAt: ${_this.cancelledAt}, doctor: ${_this.doctor})';
}


}

/// @nodoc
abstract mixin class $AppointmentCopyWith<$Res>  {
  factory $AppointmentCopyWith(Appointment value, $Res Function(Appointment) _then) = _$AppointmentCopyWithImpl;
@useResult
$Res call({
 int id, String status, String startsAt, String endsAt, DateTime? holdExpiresAt, DateTime? cancelledAt, AppointmentDoctor? doctor
});


$AppointmentDoctorCopyWith<$Res>? get doctor;

}
/// @nodoc
class _$AppointmentCopyWithImpl<$Res>
    implements $AppointmentCopyWith<$Res> {
  _$AppointmentCopyWithImpl(this._self, this._then);

  final Appointment _self;
  final $Res Function(Appointment) _then;

/// Create a copy of Appointment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? status = null,Object? startsAt = null,Object? endsAt = null,Object? holdExpiresAt = freezed,Object? cancelledAt = freezed,Object? doctor = freezed,}) {
  return _then(Appointment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String,holdExpiresAt: freezed == holdExpiresAt ? _self.holdExpiresAt : holdExpiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,cancelledAt: freezed == cancelledAt ? _self.cancelledAt : cancelledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,doctor: freezed == doctor ? _self.doctor : doctor // ignore: cast_nullable_to_non_nullable
as AppointmentDoctor?,
  ));
}
/// Create a copy of Appointment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppointmentDoctorCopyWith<$Res>? get doctor {
    if (_self.doctor == null) {
    return null;
  }

  return $AppointmentDoctorCopyWith<$Res>(_self.doctor!, (value) {
    return _then(_self.copyWith(doctor: value));
  });
}
}


/// Adds pattern-matching-related methods to [Appointment].
extension AppointmentPatterns on Appointment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Appointment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Appointment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Appointment value)  $default,){
final _that = this;
switch (_that) {
case _Appointment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Appointment value)?  $default,){
final _that = this;
switch (_that) {
case _Appointment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String status,  String startsAt,  String endsAt,  DateTime? holdExpiresAt,  DateTime? cancelledAt,  AppointmentDoctor? doctor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Appointment() when $default != null:
return $default(_that.id,_that.status,_that.startsAt,_that.endsAt,_that.holdExpiresAt,_that.cancelledAt,_that.doctor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String status,  String startsAt,  String endsAt,  DateTime? holdExpiresAt,  DateTime? cancelledAt,  AppointmentDoctor? doctor)  $default,) {final _that = this;
switch (_that) {
case _Appointment():
return $default(_that.id,_that.status,_that.startsAt,_that.endsAt,_that.holdExpiresAt,_that.cancelledAt,_that.doctor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String status,  String startsAt,  String endsAt,  DateTime? holdExpiresAt,  DateTime? cancelledAt,  AppointmentDoctor? doctor)?  $default,) {final _that = this;
switch (_that) {
case _Appointment() when $default != null:
return $default(_that.id,_that.status,_that.startsAt,_that.endsAt,_that.holdExpiresAt,_that.cancelledAt,_that.doctor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Appointment implements Appointment {
  const _Appointment({required this.id, required this.status, required this.startsAt, required this.endsAt, this.holdExpiresAt, this.cancelledAt, this.doctor});
  factory _Appointment.fromJson(Map<String, dynamic> json) => _$AppointmentFromJson(json);

@override final  int id;
/// pending | confirmed | cancelled | completed | no_show
@override final  String status;
@override final  String startsAt;
@override final  String endsAt;
/// فقط در pending
@override final  DateTime? holdExpiresAt;
@override final  DateTime? cancelledAt;
/// فقط در `GET /appointments/mine`
@override final  AppointmentDoctor? doctor;

/// Create a copy of Appointment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppointmentCopyWith<_Appointment> get copyWith => __$AppointmentCopyWithImpl<_Appointment>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppointmentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Appointment&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.holdExpiresAt, holdExpiresAt) || other.holdExpiresAt == holdExpiresAt)&&(identical(other.cancelledAt, cancelledAt) || other.cancelledAt == cancelledAt)&&(identical(other.doctor, doctor) || other.doctor == doctor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,status,startsAt,endsAt,holdExpiresAt,cancelledAt,doctor);
}

@override
String toString() {
    return 'Appointment(id: $id, status: $status, startsAt: $startsAt, endsAt: $endsAt, holdExpiresAt: $holdExpiresAt, cancelledAt: $cancelledAt, doctor: $doctor)';
}


}

/// @nodoc
abstract mixin class _$AppointmentCopyWith<$Res> implements $AppointmentCopyWith<$Res> {
  factory _$AppointmentCopyWith(_Appointment value, $Res Function(_Appointment) _then) = __$AppointmentCopyWithImpl;
@override @useResult
$Res call({
 int id, String status, String startsAt, String endsAt, DateTime? holdExpiresAt, DateTime? cancelledAt, AppointmentDoctor? doctor
});


@override $AppointmentDoctorCopyWith<$Res>? get doctor;

}
/// @nodoc
class __$AppointmentCopyWithImpl<$Res>
    implements _$AppointmentCopyWith<$Res> {
  __$AppointmentCopyWithImpl(this._self, this._then);

  final _Appointment _self;
  final $Res Function(_Appointment) _then;

/// Create a copy of Appointment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? status = null,Object? startsAt = null,Object? endsAt = null,Object? holdExpiresAt = freezed,Object? cancelledAt = freezed,Object? doctor = freezed,}) {
  return _then(_Appointment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String,holdExpiresAt: freezed == holdExpiresAt ? _self.holdExpiresAt : holdExpiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,cancelledAt: freezed == cancelledAt ? _self.cancelledAt : cancelledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,doctor: freezed == doctor ? _self.doctor : doctor // ignore: cast_nullable_to_non_nullable
as AppointmentDoctor?,
  ));
}

/// Create a copy of Appointment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppointmentDoctorCopyWith<$Res>? get doctor {
    if (_self.doctor == null) {
    return null;
  }

  return $AppointmentDoctorCopyWith<$Res>(_self.doctor!, (value) {
    return _then(_self.copyWith(doctor: value));
  });
}
}


/// @nodoc
mixin _$AppointmentDoctor {

 int get id; String? get name; String? get specialty; String? get clinicName;
/// Create a copy of AppointmentDoctor
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppointmentDoctorCopyWith<AppointmentDoctor> get copyWith => _$AppointmentDoctorCopyWithImpl<AppointmentDoctor>(this as AppointmentDoctor, _$identity);

  /// Serializes this AppointmentDoctor to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AppointmentDoctor;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppointmentDoctor&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.specialty, _this.specialty) || other.specialty == _this.specialty)&&(identical(other.clinicName, _this.clinicName) || other.clinicName == _this.clinicName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AppointmentDoctor;
  return Object.hash(runtimeType,_this.id,_this.name,_this.specialty,_this.clinicName);
}

@override
String toString() {
  final _this = this as AppointmentDoctor;
  return 'AppointmentDoctor(id: ${_this.id}, name: ${_this.name}, specialty: ${_this.specialty}, clinicName: ${_this.clinicName})';
}


}

/// @nodoc
abstract mixin class $AppointmentDoctorCopyWith<$Res>  {
  factory $AppointmentDoctorCopyWith(AppointmentDoctor value, $Res Function(AppointmentDoctor) _then) = _$AppointmentDoctorCopyWithImpl;
@useResult
$Res call({
 int id, String? name, String? specialty, String? clinicName
});




}
/// @nodoc
class _$AppointmentDoctorCopyWithImpl<$Res>
    implements $AppointmentDoctorCopyWith<$Res> {
  _$AppointmentDoctorCopyWithImpl(this._self, this._then);

  final AppointmentDoctor _self;
  final $Res Function(AppointmentDoctor) _then;

/// Create a copy of AppointmentDoctor
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = freezed,Object? specialty = freezed,Object? clinicName = freezed,}) {
  return _then(AppointmentDoctor(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,specialty: freezed == specialty ? _self.specialty : specialty // ignore: cast_nullable_to_non_nullable
as String?,clinicName: freezed == clinicName ? _self.clinicName : clinicName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AppointmentDoctor].
extension AppointmentDoctorPatterns on AppointmentDoctor {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppointmentDoctor value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppointmentDoctor() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppointmentDoctor value)  $default,){
final _that = this;
switch (_that) {
case _AppointmentDoctor():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppointmentDoctor value)?  $default,){
final _that = this;
switch (_that) {
case _AppointmentDoctor() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String? name,  String? specialty,  String? clinicName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppointmentDoctor() when $default != null:
return $default(_that.id,_that.name,_that.specialty,_that.clinicName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String? name,  String? specialty,  String? clinicName)  $default,) {final _that = this;
switch (_that) {
case _AppointmentDoctor():
return $default(_that.id,_that.name,_that.specialty,_that.clinicName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String? name,  String? specialty,  String? clinicName)?  $default,) {final _that = this;
switch (_that) {
case _AppointmentDoctor() when $default != null:
return $default(_that.id,_that.name,_that.specialty,_that.clinicName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppointmentDoctor extends AppointmentDoctor {
  const _AppointmentDoctor({required this.id, this.name, this.specialty, this.clinicName}): super._();
  factory _AppointmentDoctor.fromJson(Map<String, dynamic> json) => _$AppointmentDoctorFromJson(json);

@override final  int id;
@override final  String? name;
@override final  String? specialty;
@override final  String? clinicName;

/// Create a copy of AppointmentDoctor
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppointmentDoctorCopyWith<_AppointmentDoctor> get copyWith => __$AppointmentDoctorCopyWithImpl<_AppointmentDoctor>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppointmentDoctorToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppointmentDoctor&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.specialty, specialty) || other.specialty == specialty)&&(identical(other.clinicName, clinicName) || other.clinicName == clinicName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,specialty,clinicName);
}

@override
String toString() {
    return 'AppointmentDoctor(id: $id, name: $name, specialty: $specialty, clinicName: $clinicName)';
}


}

/// @nodoc
abstract mixin class _$AppointmentDoctorCopyWith<$Res> implements $AppointmentDoctorCopyWith<$Res> {
  factory _$AppointmentDoctorCopyWith(_AppointmentDoctor value, $Res Function(_AppointmentDoctor) _then) = __$AppointmentDoctorCopyWithImpl;
@override @useResult
$Res call({
 int id, String? name, String? specialty, String? clinicName
});




}
/// @nodoc
class __$AppointmentDoctorCopyWithImpl<$Res>
    implements _$AppointmentDoctorCopyWith<$Res> {
  __$AppointmentDoctorCopyWithImpl(this._self, this._then);

  final _AppointmentDoctor _self;
  final $Res Function(_AppointmentDoctor) _then;

/// Create a copy of AppointmentDoctor
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = freezed,Object? specialty = freezed,Object? clinicName = freezed,}) {
  return _then(_AppointmentDoctor(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,specialty: freezed == specialty ? _self.specialty : specialty // ignore: cast_nullable_to_non_nullable
as String?,clinicName: freezed == clinicName ? _self.clinicName : clinicName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$AppointmentPage {

 List<Appointment> get items; int get currentPage; int get lastPage;
/// Create a copy of AppointmentPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppointmentPageCopyWith<AppointmentPage> get copyWith => _$AppointmentPageCopyWithImpl<AppointmentPage>(this as AppointmentPage, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AppointmentPage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppointmentPage&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.currentPage, _this.currentPage) || other.currentPage == _this.currentPage)&&(identical(other.lastPage, _this.lastPage) || other.lastPage == _this.lastPage));
}


@override
int get hashCode {
  final _this = this as AppointmentPage;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.currentPage,_this.lastPage);
}

@override
String toString() {
  final _this = this as AppointmentPage;
  return 'AppointmentPage(items: ${_this.items}, currentPage: ${_this.currentPage}, lastPage: ${_this.lastPage})';
}


}

/// @nodoc
abstract mixin class $AppointmentPageCopyWith<$Res>  {
  factory $AppointmentPageCopyWith(AppointmentPage value, $Res Function(AppointmentPage) _then) = _$AppointmentPageCopyWithImpl;
@useResult
$Res call({
 List<Appointment> items, int currentPage, int lastPage
});




}
/// @nodoc
class _$AppointmentPageCopyWithImpl<$Res>
    implements $AppointmentPageCopyWith<$Res> {
  _$AppointmentPageCopyWithImpl(this._self, this._then);

  final AppointmentPage _self;
  final $Res Function(AppointmentPage) _then;

/// Create a copy of AppointmentPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? currentPage = null,Object? lastPage = null,}) {
  return _then(AppointmentPage(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<Appointment>,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,lastPage: null == lastPage ? _self.lastPage : lastPage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AppointmentPage].
extension AppointmentPagePatterns on AppointmentPage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppointmentPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppointmentPage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppointmentPage value)  $default,){
final _that = this;
switch (_that) {
case _AppointmentPage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppointmentPage value)?  $default,){
final _that = this;
switch (_that) {
case _AppointmentPage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Appointment> items,  int currentPage,  int lastPage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppointmentPage() when $default != null:
return $default(_that.items,_that.currentPage,_that.lastPage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Appointment> items,  int currentPage,  int lastPage)  $default,) {final _that = this;
switch (_that) {
case _AppointmentPage():
return $default(_that.items,_that.currentPage,_that.lastPage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Appointment> items,  int currentPage,  int lastPage)?  $default,) {final _that = this;
switch (_that) {
case _AppointmentPage() when $default != null:
return $default(_that.items,_that.currentPage,_that.lastPage);case _:
  return null;

}
}

}

/// @nodoc


class _AppointmentPage implements AppointmentPage {
  const _AppointmentPage({required  List<Appointment> items, required this.currentPage, required this.lastPage}): _items = items;
  

 final  List<Appointment> _items;
@override List<Appointment> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  int currentPage;
@override final  int lastPage;

/// Create a copy of AppointmentPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppointmentPageCopyWith<_AppointmentPage> get copyWith => __$AppointmentPageCopyWithImpl<_AppointmentPage>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppointmentPage&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.lastPage, lastPage) || other.lastPage == lastPage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),currentPage,lastPage);
}

@override
String toString() {
    return 'AppointmentPage(items: $items, currentPage: $currentPage, lastPage: $lastPage)';
}


}

/// @nodoc
abstract mixin class _$AppointmentPageCopyWith<$Res> implements $AppointmentPageCopyWith<$Res> {
  factory _$AppointmentPageCopyWith(_AppointmentPage value, $Res Function(_AppointmentPage) _then) = __$AppointmentPageCopyWithImpl;
@override @useResult
$Res call({
 List<Appointment> items, int currentPage, int lastPage
});




}
/// @nodoc
class __$AppointmentPageCopyWithImpl<$Res>
    implements _$AppointmentPageCopyWith<$Res> {
  __$AppointmentPageCopyWithImpl(this._self, this._then);

  final _AppointmentPage _self;
  final $Res Function(_AppointmentPage) _then;

/// Create a copy of AppointmentPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? currentPage = null,Object? lastPage = null,}) {
  return _then(_AppointmentPage(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<Appointment>,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,lastPage: null == lastPage ? _self.lastPage : lastPage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
