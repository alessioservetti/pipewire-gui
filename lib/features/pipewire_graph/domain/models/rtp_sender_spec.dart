import 'package:pipewire_gui/features/pipewire_graph/domain/models/pulse_module_spec.dart';
import 'package:pipewire_gui/features/pipewire_graph/domain/models/rtp_sample_format.dart';

/// `module-rtp-send`: sends what plays into a null sink, loaded before it
/// (`NullSinkSpec.forRtp`), to another machine over RTP / UDP. The stream is announced with SAP
/// (UDP 9875) to the same machine, where a receiver (`RtpReceiverSpec`) picks it up.
/// Nothing tells whether anyone is receiving.
final class RtpSenderSpec implements PulseModuleSpec {
  const RtpSenderSpec({
    required this.sinkName,
    required this.destination,
    required this.channelMap,
    this.port,
    this.rate = defaultRate,
    this.format = RtpSampleFormat.s16be,
  });

  static const name = 'module-rtp-send';

  /// Rate the module uses when `rate=` is missing.
  static const defaultRate = 48000;

  /// `node.name` of the null sink to send.
  final String sinkName;

  /// IPv4 address of the receiver.
  final String destination;

  /// Channel positions in pulse names.
  final List<String> channelMap;

  /// UDP port of the audio; null → PipeWire picks one from 46000 to 47022. The receiver reads it
  /// from the announcement.
  final int? port;

  /// Rate on the network: fixed, it does not follow the graph.
  final int rate;

  /// Sample format on the network.
  final RtpSampleFormat format;

  @override
  String get moduleName => name;

  @override
  List<String> get moduleArguments => [
    'source=$sinkName.monitor',
    'destination_ip=$destination',
    if (port case final int number) 'port=$number',
    'format=${format.name}',
    'rate=$rate',
    'channels=${channelMap.length}',
    'channel_map=${channelMap.join(',')}',
  ];
}
