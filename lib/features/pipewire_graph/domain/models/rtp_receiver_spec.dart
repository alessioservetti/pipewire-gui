import 'package:pipewire_gui/features/pipewire_graph/domain/models/pulse_module_spec.dart';

/// `module-rtp-recv`: plays into a null sink, loaded before it (`NullSinkSpec.forRtp`), every RTP
/// sender announced to this machine (`RtpSenderSpec`). A sender shows up with its first
/// announcement, within about 10 seconds; address, port and format come from there.
final class RtpReceiverSpec implements PulseModuleSpec {
  const RtpReceiverSpec({required this.sinkName, this.latencyMs});

  static const name = 'module-rtp-recv';

  /// Multicast group the RTP modules use when they are loaded without an address.
  static const multicastGroup = '224.0.0.56';

  /// Announcements sent to any address of this machine (unicast).
  static const _sapAddress = '0.0.0.0';

  /// `node.name` of the null sink to play into.
  final String sinkName;

  /// Receive buffer in milliseconds; null → module default (100).
  final int? latencyMs;

  @override
  String get moduleName => name;

  @override
  List<String> get moduleArguments => [
    'sink=$sinkName',
    'sap_address=$_sapAddress',
    if (latencyMs case final int latency) 'latency_msec=$latency',
  ];
}
