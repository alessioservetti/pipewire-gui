import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pipewire_gui/features/pipewire_graph/domain/models/pw_module.dart';

part 'pw_tcp_server.freezed.dart';

/// TCP server of pipewire-pulse (`module-native-protocol-tcp`). Only a pactl module: the node its
/// clients play into, when there is one, is a null sink made with it (`PwNode.tcpServer`).
@freezed
abstract class PwTcpServer with _$PwTcpServer {
  const PwTcpServer._();

  const factory PwTcpServer({
    required PwModule module,
    required int port,

    /// `listen=` argument, null when the module was loaded without it.
    String? listen,
  }) = _PwTcpServer;

  /// `0.0.0.0:4713`, `*:4713` without a listen address.
  String get address => '${listen ?? '*'}:$port';
}
