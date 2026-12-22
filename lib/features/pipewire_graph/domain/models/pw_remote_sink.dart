import 'package:freezed_annotation/freezed_annotation.dart';

part 'pw_remote_sink.freezed.dart';

/// Sink of another machine, reached through its TCP server.
@freezed
abstract class PwRemoteSink with _$PwRemoteSink {
  const factory PwRemoteSink({
    /// `node.name`: what `sink=` of the tunnel wants.
    required String name,

    /// Label for the UI.
    required String description,

    /// The sink is the node of the TCP server on this port (`TcpServerSpec.portProperty`).
    int? tcpServerPort,
  }) = _PwRemoteSink;
}
