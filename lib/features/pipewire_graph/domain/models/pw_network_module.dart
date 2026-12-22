import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pipewire_gui/features/pipewire_graph/domain/models/pw_module.dart';

part 'pw_network_module.freezed.dart';

/// pipewire-pulse module that moves audio over the network. Only a pactl module: the node to link,
/// when there is one, is a null sink made with it (`PwNode.network`).
@freezed
sealed class PwNetworkModule with _$PwNetworkModule {
  const PwNetworkModule._();

  /// `module-native-protocol-tcp`: receives from the TCP clients (`module-tunnel-sink`).
  const factory PwNetworkModule.tcpServer({
    required PwModule module,
    required int port,

    /// `listen=` argument, null when the module was loaded without it.
    String? listen,
  }) = PwTcpServer;

  /// `module-rtp-send`: sends the monitor of a sink over RTP / UDP.
  const factory PwNetworkModule.rtpSender({
    required PwModule module,

    /// `destination_ip=` argument, or the multicast group used without it.
    required String destination,

    /// `node.name` of the sink it sends, null when it does not send a sink monitor.
    String? sinkName,
  }) = PwRtpSender;

  /// `module-rtp-recv`: plays every RTP sender announced (SAP) at [sapAddress].
  const factory PwNetworkModule.rtpReceiver({
    required PwModule module,

    /// `sap_address=` argument, or the multicast group used without it.
    required String sapAddress,

    /// `node.name` of the sink it plays into, null → the default one.
    String? sinkName,
  }) = PwRtpReceiver;

  String get title => switch (this) {
    PwTcpServer() => 'TCP server',
    PwRtpSender() => 'RTP sender',
    PwRtpReceiver() => 'RTP receiver',
  };

  /// `*:4713` (server without a listen address), `→ 192.168.1.10`, `0.0.0.0:9875`.
  String get address => switch (this) {
    PwTcpServer(:final listen, :final port) => '${listen ?? '*'}:$port',
    PwRtpSender(:final destination) => '→ $destination',
    PwRtpReceiver(:final sapAddress) => '$sapAddress:9875',
  };
}
