// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'doctor_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Doctor {

 int get id; String? get name; String get specialty; String? get clinicName; String? get clinicAddress;/// ریال
 int? get consultationFee;/// فقط در `GET /doctors/{id}`
 String? get bio;/// آدرس کامل عکس؛ null یعنی عکسی ثبت نشده
 String? get photoUrl;
/// Create a copy of Doctor
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DoctorCopyWith<Doctor> get copyWith => _$DoctorCopyWithImpl<Doctor>(this as Doctor, _$identity);

  /// Serializes this Doctor to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Doctor;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Doctor&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.specialty, _this.specialty) || other.specialty == _this.specialty)&&(identical(other.clinicName, _this.clinicName) || other.clinicName == _this.clinicName)&&(identical(other.clinicAddress, _this.clinicAddress) || other.clinicAddress == _this.clinicAddress)&&(identical(other.consultationFee, _this.consultationFee) || other.consultationFee == _this.consultationFee)&&(identical(other.bio, _this.bio) || other.bio == _this.bio)&&(identical(other.photoUrl, _this.photoUrl) || other.photoUrl == _this.photoUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Doctor;
  return Object.hash(runtimeType,_this.id,_this.name,_this.specialty,_this.clinicName,_this.clinicAddress,_this.consultationFee,_this.bio,_this.photoUrl);
}

@override
String toString() {
  final _this = this as Doctor;
  return 'Doctor(id: ${_this.id}, name: ${_this.name}, specialty: ${_this.specialty}, clinicName: ${_this.clinicName}, clinicAddress: ${_this.clinicAddress}, consultationFee: ${_this.consultationFee}, bio: ${_this.bio}, photoUrl: ${_this.photoUrl})';
}


}

/// @nodoc
abstract mixin class $DoctorCopyWith<$Res>  {
  factory $DoctorCopyWith(Doctor value, $Res Function(Doctor) _then) = _$DoctorCopyWithImpl;
@useResult
$Res call({
 int id, String? name, String specialty, String? clinicName, String? clinicAddress, int? consultationFee, String? bio, String? photoUrl
});




}
/// @nodoc
class _$DoctorCopyWithImpl<$Res>
    implements $DoctorCopyWith<$Res> {
  _$DoctorCopyWithImpl(this._self, this._then);

  final Doctor _self;
  final $Res Function(Doctor) _then;

/// Create a copy of Doctor
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = freezed,Object? specialty = null,Object? clinicName = freezed,Object? clinicAddress = freezed,Object? consultationFee = freezed,Object? bio = freezed,Object? photoUrl = freezed,}) {
  return _then(Doctor(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,specialty: null == specialty ? _self.specialty : specialty // ignore: cast_nullable_to_non_nullable
as String,clinicName: freezed == clinicName ? _self.clinicName : clinicName // ignore: cast_nullable_to_non_nullable
as String?,clinicAddress: freezed == clinicAddress ? _self.clinicAddress : clinicAddress // ignore: cast_nullable_to_non_nullable
as String?,consultationFee: freezed == consultationFee ? _self.consultationFee : consultationFee // ignore: cast_nullable_to_non_nullable
as int?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Doctor].
extension DoctorPatterns on Doctor {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Doctor value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Doctor() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Doctor value)  $default,){
final _that = this;
switch (_that) {
case _Doctor():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Doctor value)?  $default,){
final _that = this;
switch (_that) {
case _Doctor() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String? name,  String specialty,  String? clinicName,  String? clinicAddress,  int? consultationFee,  String? bio,  String? photoUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Doctor() when $default != null:
return $default(_that.id,_that.name,_that.specialty,_that.clinicName,_that.clinicAddress,_that.consultationFee,_that.bio,_that.photoUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String? name,  String specialty,  String? clinicName,  String? clinicAddress,  int? consultationFee,  String? bio,  String? photoUrl)  $default,) {final _that = this;
switch (_that) {
case _Doctor():
return $default(_that.id,_that.name,_that.specialty,_that.clinicName,_that.clinicAddress,_that.consultationFee,_that.bio,_that.photoUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String? name,  String specialty,  String? clinicName,  String? clinicAddress,  int? consultationFee,  String? bio,  String? photoUrl)?  $default,) {final _that = this;
switch (_that) {
case _Doctor() when $default != null:
return $default(_that.id,_that.name,_that.specialty,_that.clinicName,_that.clinicAddress,_that.consultationFee,_that.bio,_that.photoUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Doctor extends Doctor {
  const _Doctor({required this.id, this.name, required this.specialty, this.clinicName, this.clinicAddress, this.consultationFee, this.bio, this.photoUrl}): super._();
  factory _Doctor.fromJson(Map<String, dynamic> json) => _$DoctorFromJson(json);

@override final  int id;
@override final  String? name;
@override final  String specialty;
@override final  String? clinicName;
@override final  String? clinicAddress;
/// ریال
@override final  int? consultationFee;
/// فقط در `GET /doctors/{id}`
@override final  String? bio;
/// آدرس کامل عکس؛ null یعنی عکسی ثبت نشده
@override final  String? photoUrl;

/// Create a copy of Doctor
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DoctorCopyWith<_Doctor> get copyWith => __$DoctorCopyWithImpl<_Doctor>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DoctorToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Doctor&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.specialty, specialty) || other.specialty == specialty)&&(identical(other.clinicName, clinicName) || other.clinicName == clinicName)&&(identical(other.clinicAddress, clinicAddress) || other.clinicAddress == clinicAddress)&&(identical(other.consultationFee, consultationFee) || other.consultationFee == consultationFee)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,specialty,clinicName,clinicAddress,consultationFee,bio,photoUrl);
}

@override
String toString() {
    return 'Doctor(id: $id, name: $name, specialty: $specialty, clinicName: $clinicName, clinicAddress: $clinicAddress, consultationFee: $consultationFee, bio: $bio, photoUrl: $photoUrl)';
}


}

/// @nodoc
abstract mixin class _$DoctorCopyWith<$Res> implements $DoctorCopyWith<$Res> {
  factory _$DoctorCopyWith(_Doctor value, $Res Function(_Doctor) _then) = __$DoctorCopyWithImpl;
@override @useResult
$Res call({
 int id, String? name, String specialty, String? clinicName, String? clinicAddress, int? consultationFee, String? bio, String? photoUrl
});




}
/// @nodoc
class __$DoctorCopyWithImpl<$Res>
    implements _$DoctorCopyWith<$Res> {
  __$DoctorCopyWithImpl(this._self, this._then);

  final _Doctor _self;
  final $Res Function(_Doctor) _then;

/// Create a copy of Doctor
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = freezed,Object? specialty = null,Object? clinicName = freezed,Object? clinicAddress = freezed,Object? consultationFee = freezed,Object? bio = freezed,Object? photoUrl = freezed,}) {
  return _then(_Doctor(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,specialty: null == specialty ? _self.specialty : specialty // ignore: cast_nullable_to_non_nullable
as String,clinicName: freezed == clinicName ? _self.clinicName : clinicName // ignore: cast_nullable_to_non_nullable
as String?,clinicAddress: freezed == clinicAddress ? _self.clinicAddress : clinicAddress // ignore: cast_nullable_to_non_nullable
as String?,consultationFee: freezed == consultationFee ? _self.consultationFee : consultationFee // ignore: cast_nullable_to_non_nullable
as int?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$DoctorPage {

 List<Doctor> get items; int get currentPage; int get lastPage;
/// Create a copy of DoctorPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DoctorPageCopyWith<DoctorPage> get copyWith => _$DoctorPageCopyWithImpl<DoctorPage>(this as DoctorPage, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DoctorPage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DoctorPage&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.currentPage, _this.currentPage) || other.currentPage == _this.currentPage)&&(identical(other.lastPage, _this.lastPage) || other.lastPage == _this.lastPage));
}


@override
int get hashCode {
  final _this = this as DoctorPage;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.currentPage,_this.lastPage);
}

@override
String toString() {
  final _this = this as DoctorPage;
  return 'DoctorPage(items: ${_this.items}, currentPage: ${_this.currentPage}, lastPage: ${_this.lastPage})';
}


}

/// @nodoc
abstract mixin class $DoctorPageCopyWith<$Res>  {
  factory $DoctorPageCopyWith(DoctorPage value, $Res Function(DoctorPage) _then) = _$DoctorPageCopyWithImpl;
@useResult
$Res call({
 List<Doctor> items, int currentPage, int lastPage
});




}
/// @nodoc
class _$DoctorPageCopyWithImpl<$Res>
    implements $DoctorPageCopyWith<$Res> {
  _$DoctorPageCopyWithImpl(this._self, this._then);

  final DoctorPage _self;
  final $Res Function(DoctorPage) _then;

/// Create a copy of DoctorPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? currentPage = null,Object? lastPage = null,}) {
  return _then(DoctorPage(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<Doctor>,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,lastPage: null == lastPage ? _self.lastPage : lastPage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DoctorPage].
extension DoctorPagePatterns on DoctorPage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DoctorPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DoctorPage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DoctorPage value)  $default,){
final _that = this;
switch (_that) {
case _DoctorPage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DoctorPage value)?  $default,){
final _that = this;
switch (_that) {
case _DoctorPage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Doctor> items,  int currentPage,  int lastPage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DoctorPage() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Doctor> items,  int currentPage,  int lastPage)  $default,) {final _that = this;
switch (_that) {
case _DoctorPage():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Doctor> items,  int currentPage,  int lastPage)?  $default,) {final _that = this;
switch (_that) {
case _DoctorPage() when $default != null:
return $default(_that.items,_that.currentPage,_that.lastPage);case _:
  return null;

}
}

}

/// @nodoc


class _DoctorPage implements DoctorPage {
  const _DoctorPage({required  List<Doctor> items, required this.currentPage, required this.lastPage}): _items = items;
  

 final  List<Doctor> _items;
@override List<Doctor> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  int currentPage;
@override final  int lastPage;

/// Create a copy of DoctorPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DoctorPageCopyWith<_DoctorPage> get copyWith => __$DoctorPageCopyWithImpl<_DoctorPage>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DoctorPage&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.lastPage, lastPage) || other.lastPage == lastPage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),currentPage,lastPage);
}

@override
String toString() {
    return 'DoctorPage(items: $items, currentPage: $currentPage, lastPage: $lastPage)';
}


}

/// @nodoc
abstract mixin class _$DoctorPageCopyWith<$Res> implements $DoctorPageCopyWith<$Res> {
  factory _$DoctorPageCopyWith(_DoctorPage value, $Res Function(_DoctorPage) _then) = __$DoctorPageCopyWithImpl;
@override @useResult
$Res call({
 List<Doctor> items, int currentPage, int lastPage
});




}
/// @nodoc
class __$DoctorPageCopyWithImpl<$Res>
    implements _$DoctorPageCopyWith<$Res> {
  __$DoctorPageCopyWithImpl(this._self, this._then);

  final _DoctorPage _self;
  final $Res Function(_DoctorPage) _then;

/// Create a copy of DoctorPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? currentPage = null,Object? lastPage = null,}) {
  return _then(_DoctorPage(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<Doctor>,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,lastPage: null == lastPage ? _self.lastPage : lastPage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
