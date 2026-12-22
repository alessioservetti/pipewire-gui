// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pactl_sink_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PactlSinkDto {

/// `node.name` of the sink.
 String get name;/// pactl prints `(null)` when the description is not plain ASCII.
 String? get description;/// Node properties, all as strings.
 Map<String, dynamic> get properties;
/// Create a copy of PactlSinkDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PactlSinkDtoCopyWith<PactlSinkDto> get copyWith => _$PactlSinkDtoCopyWithImpl<PactlSinkDto>(this as PactlSinkDto, _$identity);

  /// Serializes this PactlSinkDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PactlSinkDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PactlSinkDto&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&const DeepCollectionEquality().equals(other.properties, _this.properties));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PactlSinkDto;
  return Object.hash(runtimeType,_this.name,_this.description,const DeepCollectionEquality().hash(_this.properties));
}

@override
String toString() {
  final _this = this as PactlSinkDto;
  return 'PactlSinkDto(name: ${_this.name}, description: ${_this.description}, properties: ${_this.properties})';
}


}

/// @nodoc
abstract mixin class $PactlSinkDtoCopyWith<$Res>  {
  factory $PactlSinkDtoCopyWith(PactlSinkDto value, $Res Function(PactlSinkDto) _then) = _$PactlSinkDtoCopyWithImpl;
@useResult
$Res call({
 String name, String? description, Map<String, dynamic> properties
});




}
/// @nodoc
class _$PactlSinkDtoCopyWithImpl<$Res>
    implements $PactlSinkDtoCopyWith<$Res> {
  _$PactlSinkDtoCopyWithImpl(this._self, this._then);

  final PactlSinkDto _self;
  final $Res Function(PactlSinkDto) _then;

/// Create a copy of PactlSinkDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = freezed,Object? properties = null,}) {
  return _then(PactlSinkDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,properties: null == properties ? _self.properties : properties // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [PactlSinkDto].
extension PactlSinkDtoPatterns on PactlSinkDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PactlSinkDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PactlSinkDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PactlSinkDto value)  $default,){
final _that = this;
switch (_that) {
case _PactlSinkDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PactlSinkDto value)?  $default,){
final _that = this;
switch (_that) {
case _PactlSinkDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String? description,  Map<String, dynamic> properties)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PactlSinkDto() when $default != null:
return $default(_that.name,_that.description,_that.properties);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String? description,  Map<String, dynamic> properties)  $default,) {final _that = this;
switch (_that) {
case _PactlSinkDto():
return $default(_that.name,_that.description,_that.properties);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String? description,  Map<String, dynamic> properties)?  $default,) {final _that = this;
switch (_that) {
case _PactlSinkDto() when $default != null:
return $default(_that.name,_that.description,_that.properties);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PactlSinkDto implements PactlSinkDto {
  const _PactlSinkDto({required this.name, this.description,  Map<String, dynamic> properties = const <String, dynamic>{}}): _properties = properties;
  factory _PactlSinkDto.fromJson(Map<String, dynamic> json) => _$PactlSinkDtoFromJson(json);

/// `node.name` of the sink.
@override final  String name;
/// pactl prints `(null)` when the description is not plain ASCII.
@override final  String? description;
/// Node properties, all as strings.
 final  Map<String, dynamic> _properties;
/// Node properties, all as strings.
@override@JsonKey() Map<String, dynamic> get properties {
  if (_properties is EqualUnmodifiableMapView) return _properties;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_properties);
}


/// Create a copy of PactlSinkDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PactlSinkDtoCopyWith<_PactlSinkDto> get copyWith => __$PactlSinkDtoCopyWithImpl<_PactlSinkDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PactlSinkDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PactlSinkDto&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.properties, _properties));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,description,const DeepCollectionEquality().hash(_properties));
}

@override
String toString() {
    return 'PactlSinkDto(name: $name, description: $description, properties: $properties)';
}


}

/// @nodoc
abstract mixin class _$PactlSinkDtoCopyWith<$Res> implements $PactlSinkDtoCopyWith<$Res> {
  factory _$PactlSinkDtoCopyWith(_PactlSinkDto value, $Res Function(_PactlSinkDto) _then) = __$PactlSinkDtoCopyWithImpl;
@override @useResult
$Res call({
 String name, String? description, Map<String, dynamic> properties
});




}
/// @nodoc
class __$PactlSinkDtoCopyWithImpl<$Res>
    implements _$PactlSinkDtoCopyWith<$Res> {
  __$PactlSinkDtoCopyWithImpl(this._self, this._then);

  final _PactlSinkDto _self;
  final $Res Function(_PactlSinkDto) _then;

/// Create a copy of PactlSinkDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = freezed,Object? properties = null,}) {
  return _then(_PactlSinkDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,properties: null == properties ? _self._properties : properties // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

// dart format on
