// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pw_network_module.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PwNetworkModule {

 PwModule get module;
/// Create a copy of PwNetworkModule
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PwNetworkModuleCopyWith<PwNetworkModule> get copyWith => _$PwNetworkModuleCopyWithImpl<PwNetworkModule>(this as PwNetworkModule, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PwNetworkModule;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PwNetworkModule&&(identical(other.module, _this.module) || other.module == _this.module));
}


@override
int get hashCode {
  final _this = this as PwNetworkModule;
  return Object.hash(runtimeType,_this.module);
}

@override
String toString() {
  final _this = this as PwNetworkModule;
  return 'PwNetworkModule(module: ${_this.module})';
}


}

/// @nodoc
abstract mixin class $PwNetworkModuleCopyWith<$Res>  {
  factory $PwNetworkModuleCopyWith(PwNetworkModule value, $Res Function(PwNetworkModule) _then) = _$PwNetworkModuleCopyWithImpl;
@useResult
$Res call({
 PwModule module
});


$PwModuleCopyWith<$Res> get module;

}
/// @nodoc
class _$PwNetworkModuleCopyWithImpl<$Res>
    implements $PwNetworkModuleCopyWith<$Res> {
  _$PwNetworkModuleCopyWithImpl(this._self, this._then);

  final PwNetworkModule _self;
  final $Res Function(PwNetworkModule) _then;

/// Create a copy of PwNetworkModule
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? module = null,}) {
  return _then(_self.copyWith(
module: null == module ? _self.module : module // ignore: cast_nullable_to_non_nullable
as PwModule,
  ));
}
/// Create a copy of PwNetworkModule
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PwModuleCopyWith<$Res> get module {
  
  return $PwModuleCopyWith<$Res>(_self.module, (value) {
    return _then(_self.copyWith(module: value));
  });
}
}


/// Adds pattern-matching-related methods to [PwNetworkModule].
extension PwNetworkModulePatterns on PwNetworkModule {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PwTcpServer value)?  tcpServer,TResult Function( PwRtpSender value)?  rtpSender,TResult Function( PwRtpReceiver value)?  rtpReceiver,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PwTcpServer() when tcpServer != null:
return tcpServer(_that);case PwRtpSender() when rtpSender != null:
return rtpSender(_that);case PwRtpReceiver() when rtpReceiver != null:
return rtpReceiver(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PwTcpServer value)  tcpServer,required TResult Function( PwRtpSender value)  rtpSender,required TResult Function( PwRtpReceiver value)  rtpReceiver,}){
final _that = this;
switch (_that) {
case PwTcpServer():
return tcpServer(_that);case PwRtpSender():
return rtpSender(_that);case PwRtpReceiver():
return rtpReceiver(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PwTcpServer value)?  tcpServer,TResult? Function( PwRtpSender value)?  rtpSender,TResult? Function( PwRtpReceiver value)?  rtpReceiver,}){
final _that = this;
switch (_that) {
case PwTcpServer() when tcpServer != null:
return tcpServer(_that);case PwRtpSender() when rtpSender != null:
return rtpSender(_that);case PwRtpReceiver() when rtpReceiver != null:
return rtpReceiver(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( PwModule module,  int port,  String? listen)?  tcpServer,TResult Function( PwModule module,  String destination,  String? sinkName)?  rtpSender,TResult Function( PwModule module,  String sapAddress,  String? sinkName)?  rtpReceiver,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PwTcpServer() when tcpServer != null:
return tcpServer(_that.module,_that.port,_that.listen);case PwRtpSender() when rtpSender != null:
return rtpSender(_that.module,_that.destination,_that.sinkName);case PwRtpReceiver() when rtpReceiver != null:
return rtpReceiver(_that.module,_that.sapAddress,_that.sinkName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( PwModule module,  int port,  String? listen)  tcpServer,required TResult Function( PwModule module,  String destination,  String? sinkName)  rtpSender,required TResult Function( PwModule module,  String sapAddress,  String? sinkName)  rtpReceiver,}) {final _that = this;
switch (_that) {
case PwTcpServer():
return tcpServer(_that.module,_that.port,_that.listen);case PwRtpSender():
return rtpSender(_that.module,_that.destination,_that.sinkName);case PwRtpReceiver():
return rtpReceiver(_that.module,_that.sapAddress,_that.sinkName);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( PwModule module,  int port,  String? listen)?  tcpServer,TResult? Function( PwModule module,  String destination,  String? sinkName)?  rtpSender,TResult? Function( PwModule module,  String sapAddress,  String? sinkName)?  rtpReceiver,}) {final _that = this;
switch (_that) {
case PwTcpServer() when tcpServer != null:
return tcpServer(_that.module,_that.port,_that.listen);case PwRtpSender() when rtpSender != null:
return rtpSender(_that.module,_that.destination,_that.sinkName);case PwRtpReceiver() when rtpReceiver != null:
return rtpReceiver(_that.module,_that.sapAddress,_that.sinkName);case _:
  return null;

}
}

}

/// @nodoc


class PwTcpServer extends PwNetworkModule {
  const PwTcpServer({required this.module, required this.port, this.listen}): super._();
  

@override final  PwModule module;
 final  int port;
/// `listen=` argument, null when the module was loaded without it.
 final  String? listen;

/// Create a copy of PwNetworkModule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PwTcpServerCopyWith<PwTcpServer> get copyWith => _$PwTcpServerCopyWithImpl<PwTcpServer>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PwTcpServer&&(identical(other.module, module) || other.module == module)&&(identical(other.port, port) || other.port == port)&&(identical(other.listen, listen) || other.listen == listen));
}


@override
int get hashCode {
    return Object.hash(runtimeType,module,port,listen);
}

@override
String toString() {
    return 'PwNetworkModule.tcpServer(module: $module, port: $port, listen: $listen)';
}


}

/// @nodoc
abstract mixin class $PwTcpServerCopyWith<$Res> implements $PwNetworkModuleCopyWith<$Res> {
  factory $PwTcpServerCopyWith(PwTcpServer value, $Res Function(PwTcpServer) _then) = _$PwTcpServerCopyWithImpl;
@override @useResult
$Res call({
 PwModule module, int port, String? listen
});


@override $PwModuleCopyWith<$Res> get module;

}
/// @nodoc
class _$PwTcpServerCopyWithImpl<$Res>
    implements $PwTcpServerCopyWith<$Res> {
  _$PwTcpServerCopyWithImpl(this._self, this._then);

  final PwTcpServer _self;
  final $Res Function(PwTcpServer) _then;

/// Create a copy of PwNetworkModule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? module = null,Object? port = null,Object? listen = freezed,}) {
  return _then(PwTcpServer(
module: null == module ? _self.module : module // ignore: cast_nullable_to_non_nullable
as PwModule,port: null == port ? _self.port : port // ignore: cast_nullable_to_non_nullable
as int,listen: freezed == listen ? _self.listen : listen // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of PwNetworkModule
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PwModuleCopyWith<$Res> get module {
  
  return $PwModuleCopyWith<$Res>(_self.module, (value) {
    return _then(_self.copyWith(module: value));
  });
}
}

/// @nodoc


class PwRtpSender extends PwNetworkModule {
  const PwRtpSender({required this.module, required this.destination, this.sinkName}): super._();
  

@override final  PwModule module;
/// `destination_ip=` argument, or the multicast group used without it.
 final  String destination;
/// `node.name` of the sink it sends, null when it does not send a sink monitor.
 final  String? sinkName;

/// Create a copy of PwNetworkModule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PwRtpSenderCopyWith<PwRtpSender> get copyWith => _$PwRtpSenderCopyWithImpl<PwRtpSender>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PwRtpSender&&(identical(other.module, module) || other.module == module)&&(identical(other.destination, destination) || other.destination == destination)&&(identical(other.sinkName, sinkName) || other.sinkName == sinkName));
}


@override
int get hashCode {
    return Object.hash(runtimeType,module,destination,sinkName);
}

@override
String toString() {
    return 'PwNetworkModule.rtpSender(module: $module, destination: $destination, sinkName: $sinkName)';
}


}

/// @nodoc
abstract mixin class $PwRtpSenderCopyWith<$Res> implements $PwNetworkModuleCopyWith<$Res> {
  factory $PwRtpSenderCopyWith(PwRtpSender value, $Res Function(PwRtpSender) _then) = _$PwRtpSenderCopyWithImpl;
@override @useResult
$Res call({
 PwModule module, String destination, String? sinkName
});


@override $PwModuleCopyWith<$Res> get module;

}
/// @nodoc
class _$PwRtpSenderCopyWithImpl<$Res>
    implements $PwRtpSenderCopyWith<$Res> {
  _$PwRtpSenderCopyWithImpl(this._self, this._then);

  final PwRtpSender _self;
  final $Res Function(PwRtpSender) _then;

/// Create a copy of PwNetworkModule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? module = null,Object? destination = null,Object? sinkName = freezed,}) {
  return _then(PwRtpSender(
module: null == module ? _self.module : module // ignore: cast_nullable_to_non_nullable
as PwModule,destination: null == destination ? _self.destination : destination // ignore: cast_nullable_to_non_nullable
as String,sinkName: freezed == sinkName ? _self.sinkName : sinkName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of PwNetworkModule
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PwModuleCopyWith<$Res> get module {
  
  return $PwModuleCopyWith<$Res>(_self.module, (value) {
    return _then(_self.copyWith(module: value));
  });
}
}

/// @nodoc


class PwRtpReceiver extends PwNetworkModule {
  const PwRtpReceiver({required this.module, required this.sapAddress, this.sinkName}): super._();
  

@override final  PwModule module;
/// `sap_address=` argument, or the multicast group used without it.
 final  String sapAddress;
/// `node.name` of the sink it plays into, null → the default one.
 final  String? sinkName;

/// Create a copy of PwNetworkModule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PwRtpReceiverCopyWith<PwRtpReceiver> get copyWith => _$PwRtpReceiverCopyWithImpl<PwRtpReceiver>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PwRtpReceiver&&(identical(other.module, module) || other.module == module)&&(identical(other.sapAddress, sapAddress) || other.sapAddress == sapAddress)&&(identical(other.sinkName, sinkName) || other.sinkName == sinkName));
}


@override
int get hashCode {
    return Object.hash(runtimeType,module,sapAddress,sinkName);
}

@override
String toString() {
    return 'PwNetworkModule.rtpReceiver(module: $module, sapAddress: $sapAddress, sinkName: $sinkName)';
}


}

/// @nodoc
abstract mixin class $PwRtpReceiverCopyWith<$Res> implements $PwNetworkModuleCopyWith<$Res> {
  factory $PwRtpReceiverCopyWith(PwRtpReceiver value, $Res Function(PwRtpReceiver) _then) = _$PwRtpReceiverCopyWithImpl;
@override @useResult
$Res call({
 PwModule module, String sapAddress, String? sinkName
});


@override $PwModuleCopyWith<$Res> get module;

}
/// @nodoc
class _$PwRtpReceiverCopyWithImpl<$Res>
    implements $PwRtpReceiverCopyWith<$Res> {
  _$PwRtpReceiverCopyWithImpl(this._self, this._then);

  final PwRtpReceiver _self;
  final $Res Function(PwRtpReceiver) _then;

/// Create a copy of PwNetworkModule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? module = null,Object? sapAddress = null,Object? sinkName = freezed,}) {
  return _then(PwRtpReceiver(
module: null == module ? _self.module : module // ignore: cast_nullable_to_non_nullable
as PwModule,sapAddress: null == sapAddress ? _self.sapAddress : sapAddress // ignore: cast_nullable_to_non_nullable
as String,sinkName: freezed == sinkName ? _self.sinkName : sinkName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of PwNetworkModule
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
