// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pw_tcp_server.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PwTcpServer {

 PwModule get module; int get port;/// `listen=` argument, null when the module was loaded without it.
 String? get listen;
/// Create a copy of PwTcpServer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PwTcpServerCopyWith<PwTcpServer> get copyWith => _$PwTcpServerCopyWithImpl<PwTcpServer>(this as PwTcpServer, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PwTcpServer;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PwTcpServer&&(identical(other.module, _this.module) || other.module == _this.module)&&(identical(other.port, _this.port) || other.port == _this.port)&&(identical(other.listen, _this.listen) || other.listen == _this.listen));
}


@override
int get hashCode {
  final _this = this as PwTcpServer;
  return Object.hash(runtimeType,_this.module,_this.port,_this.listen);
}

@override
String toString() {
  final _this = this as PwTcpServer;
  return 'PwTcpServer(module: ${_this.module}, port: ${_this.port}, listen: ${_this.listen})';
}


}

/// @nodoc
abstract mixin class $PwTcpServerCopyWith<$Res>  {
  factory $PwTcpServerCopyWith(PwTcpServer value, $Res Function(PwTcpServer) _then) = _$PwTcpServerCopyWithImpl;
@useResult
$Res call({
 PwModule module, int port, String? listen
});


$PwModuleCopyWith<$Res> get module;

}
/// @nodoc
class _$PwTcpServerCopyWithImpl<$Res>
    implements $PwTcpServerCopyWith<$Res> {
  _$PwTcpServerCopyWithImpl(this._self, this._then);

  final PwTcpServer _self;
  final $Res Function(PwTcpServer) _then;

/// Create a copy of PwTcpServer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? module = null,Object? port = null,Object? listen = freezed,}) {
  return _then(PwTcpServer(
module: null == module ? _self.module : module // ignore: cast_nullable_to_non_nullable
as PwModule,port: null == port ? _self.port : port // ignore: cast_nullable_to_non_nullable
as int,listen: freezed == listen ? _self.listen : listen // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of PwTcpServer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PwModuleCopyWith<$Res> get module {
  
  return $PwModuleCopyWith<$Res>(_self.module, (value) {
    return _then(_self.copyWith(module: value));
  });
}
}


/// Adds pattern-matching-related methods to [PwTcpServer].
extension PwTcpServerPatterns on PwTcpServer {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PwTcpServer value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PwTcpServer() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PwTcpServer value)  $default,){
final _that = this;
switch (_that) {
case _PwTcpServer():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PwTcpServer value)?  $default,){
final _that = this;
switch (_that) {
case _PwTcpServer() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PwModule module,  int port,  String? listen)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PwTcpServer() when $default != null:
return $default(_that.module,_that.port,_that.listen);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PwModule module,  int port,  String? listen)  $default,) {final _that = this;
switch (_that) {
case _PwTcpServer():
return $default(_that.module,_that.port,_that.listen);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PwModule module,  int port,  String? listen)?  $default,) {final _that = this;
switch (_that) {
case _PwTcpServer() when $default != null:
return $default(_that.module,_that.port,_that.listen);case _:
  return null;

}
}

}

/// @nodoc


class _PwTcpServer extends PwTcpServer {
  const _PwTcpServer({required this.module, required this.port, this.listen}): super._();
  

@override final  PwModule module;
@override final  int port;
/// `listen=` argument, null when the module was loaded without it.
@override final  String? listen;

/// Create a copy of PwTcpServer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PwTcpServerCopyWith<_PwTcpServer> get copyWith => __$PwTcpServerCopyWithImpl<_PwTcpServer>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PwTcpServer&&(identical(other.module, module) || other.module == module)&&(identical(other.port, port) || other.port == port)&&(identical(other.listen, listen) || other.listen == listen));
}


@override
int get hashCode {
    return Object.hash(runtimeType,module,port,listen);
}

@override
String toString() {
    return 'PwTcpServer(module: $module, port: $port, listen: $listen)';
}


}

/// @nodoc
abstract mixin class _$PwTcpServerCopyWith<$Res> implements $PwTcpServerCopyWith<$Res> {
  factory _$PwTcpServerCopyWith(_PwTcpServer value, $Res Function(_PwTcpServer) _then) = __$PwTcpServerCopyWithImpl;
@override @useResult
$Res call({
 PwModule module, int port, String? listen
});


@override $PwModuleCopyWith<$Res> get module;

}
/// @nodoc
class __$PwTcpServerCopyWithImpl<$Res>
    implements _$PwTcpServerCopyWith<$Res> {
  __$PwTcpServerCopyWithImpl(this._self, this._then);

  final _PwTcpServer _self;
  final $Res Function(_PwTcpServer) _then;

/// Create a copy of PwTcpServer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? module = null,Object? port = null,Object? listen = freezed,}) {
  return _then(_PwTcpServer(
module: null == module ? _self.module : module // ignore: cast_nullable_to_non_nullable
as PwModule,port: null == port ? _self.port : port // ignore: cast_nullable_to_non_nullable
as int,listen: freezed == listen ? _self.listen : listen // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of PwTcpServer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PwModuleCopyWith<$Res> get module {
  
  return $PwModuleCopyWith<$Res>(_self.module, (value) {
    return _then(_self.copyWith(module: value));
  });
}
}

// dart format on
