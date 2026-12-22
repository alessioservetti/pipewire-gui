// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pw_remote_sink.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PwRemoteSink {

/// `node.name`: what `sink=` of the tunnel wants.
 String get name;/// Label for the UI.
 String get description;/// The sink is the node of the TCP server on this port (`TcpServerSpec.portProperty`).
 int? get tcpServerPort;
/// Create a copy of PwRemoteSink
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PwRemoteSinkCopyWith<PwRemoteSink> get copyWith => _$PwRemoteSinkCopyWithImpl<PwRemoteSink>(this as PwRemoteSink, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PwRemoteSink;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PwRemoteSink&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.tcpServerPort, _this.tcpServerPort) || other.tcpServerPort == _this.tcpServerPort));
}


@override
int get hashCode {
  final _this = this as PwRemoteSink;
  return Object.hash(runtimeType,_this.name,_this.description,_this.tcpServerPort);
}

@override
String toString() {
  final _this = this as PwRemoteSink;
  return 'PwRemoteSink(name: ${_this.name}, description: ${_this.description}, tcpServerPort: ${_this.tcpServerPort})';
}


}

/// @nodoc
abstract mixin class $PwRemoteSinkCopyWith<$Res>  {
  factory $PwRemoteSinkCopyWith(PwRemoteSink value, $Res Function(PwRemoteSink) _then) = _$PwRemoteSinkCopyWithImpl;
@useResult
$Res call({
 String name, String description, int? tcpServerPort
});




}
/// @nodoc
class _$PwRemoteSinkCopyWithImpl<$Res>
    implements $PwRemoteSinkCopyWith<$Res> {
  _$PwRemoteSinkCopyWithImpl(this._self, this._then);

  final PwRemoteSink _self;
  final $Res Function(PwRemoteSink) _then;

/// Create a copy of PwRemoteSink
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = null,Object? tcpServerPort = freezed,}) {
  return _then(PwRemoteSink(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,tcpServerPort: freezed == tcpServerPort ? _self.tcpServerPort : tcpServerPort // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [PwRemoteSink].
extension PwRemoteSinkPatterns on PwRemoteSink {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PwRemoteSink value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PwRemoteSink() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PwRemoteSink value)  $default,){
final _that = this;
switch (_that) {
case _PwRemoteSink():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PwRemoteSink value)?  $default,){
final _that = this;
switch (_that) {
case _PwRemoteSink() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String description,  int? tcpServerPort)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PwRemoteSink() when $default != null:
return $default(_that.name,_that.description,_that.tcpServerPort);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String description,  int? tcpServerPort)  $default,) {final _that = this;
switch (_that) {
case _PwRemoteSink():
return $default(_that.name,_that.description,_that.tcpServerPort);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String description,  int? tcpServerPort)?  $default,) {final _that = this;
switch (_that) {
case _PwRemoteSink() when $default != null:
return $default(_that.name,_that.description,_that.tcpServerPort);case _:
  return null;

}
}

}

/// @nodoc


class _PwRemoteSink implements PwRemoteSink {
  const _PwRemoteSink({required this.name, required this.description, this.tcpServerPort});
  

/// `node.name`: what `sink=` of the tunnel wants.
@override final  String name;
/// Label for the UI.
@override final  String description;
/// The sink is the node of the TCP server on this port (`TcpServerSpec.portProperty`).
@override final  int? tcpServerPort;

/// Create a copy of PwRemoteSink
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PwRemoteSinkCopyWith<_PwRemoteSink> get copyWith => __$PwRemoteSinkCopyWithImpl<_PwRemoteSink>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PwRemoteSink&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.tcpServerPort, tcpServerPort) || other.tcpServerPort == tcpServerPort));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,description,tcpServerPort);
}

@override
String toString() {
    return 'PwRemoteSink(name: $name, description: $description, tcpServerPort: $tcpServerPort)';
}


}

/// @nodoc
abstract mixin class _$PwRemoteSinkCopyWith<$Res> implements $PwRemoteSinkCopyWith<$Res> {
  factory _$PwRemoteSinkCopyWith(_PwRemoteSink value, $Res Function(_PwRemoteSink) _then) = __$PwRemoteSinkCopyWithImpl;
@override @useResult
$Res call({
 String name, String description, int? tcpServerPort
});




}
/// @nodoc
class __$PwRemoteSinkCopyWithImpl<$Res>
    implements _$PwRemoteSinkCopyWith<$Res> {
  __$PwRemoteSinkCopyWithImpl(this._self, this._then);

  final _PwRemoteSink _self;
  final $Res Function(_PwRemoteSink) _then;

/// Create a copy of PwRemoteSink
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = null,Object? tcpServerPort = freezed,}) {
  return _then(_PwRemoteSink(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,tcpServerPort: freezed == tcpServerPort ? _self.tcpServerPort : tcpServerPort // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
