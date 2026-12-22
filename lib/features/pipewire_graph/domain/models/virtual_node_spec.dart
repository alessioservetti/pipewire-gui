import 'package:pipewire_gui/features/pipewire_graph/domain/models/pulse_module_spec.dart';
import 'package:pipewire_gui/features/pipewire_graph/domain/models/pulse_sample_format.dart';
import 'package:pipewire_gui/features/pipewire_graph/domain/models/tcp_server_spec.dart';

/// A virtual node to create with `pactl load-module` (pipewire-pulse modules).
///
/// Arguments follow pipewire-pulse's parser (module_args_add_props): `key=value` separated by
/// spaces, a value quoted only when it starts with `"` or `'`, `\` escapes the next character.
/// Node properties (`sink_properties` / `source_properties`) are a second `key=value` list
/// quoted inside that value: `sink_properties='device.description="Virtual Sink"'`.
/// Each argument is passed to pactl as its own argv entry, no shell involved.
sealed class VirtualNodeSpec implements PulseModuleSpec {
  const VirtualNodeSpec({
    required this.name,
    required this.channelMap,
    this.description = '',
    this.rate,
    this.resampleDisable = false,
    this.extraProperties = '',
  });

  /// `node.name` (letters, digits, `_ . -`).
  final String name;

  /// `device.description`, the label shown everywhere; empty → [name].
  final String description;

  /// Channel positions in pulse names (`front-left`, `aux0`, ...); channels = its length.
  final List<String> channelMap;

  /// Explicit sample rate; null → the node follows the graph rate.
  final int? rate;

  /// `resample.disable`: the node never resamples, it always runs at the graph rate.
  /// Not together with [rate]: a fixed rate that cannot be converted fails to start as soon as
  /// the graph runs at another rate.
  final bool resampleDisable;

  /// More node properties, `key=value` separated by spaces, passed as they are.
  final String extraProperties;

  /// `channels` + `channel_map`: always consistent, the count comes from the map.
  List<String> get _channelArguments => ['channels=${channelMap.length}', 'channel_map=${channelMap.join(',')}'];

  /// Node properties as one quoted module argument value. [audioRate] goes in as `audio.rate`
  /// for the modules that accept `rate=` but do not apply it (remap-sink / remap-source).
  String _properties({int? audioRate, int? tcpServerPort, bool forRtp = false}) => _quoted([
    'device.description=${_quoted(description.isEmpty ? name : description, '"')}',
    if (audioRate != null) 'audio.rate=$audioRate',
    if (tcpServerPort != null) '${TcpServerSpec.portProperty}=$tcpServerPort',
    if (forRtp) '${NullSinkSpec.rtpProperty}=true',
    if (resampleDisable) 'resample.disable=true',
    if (extraProperties.trim().isNotEmpty) extraProperties.trim(),
  ].join(' '), "'");
}

/// `module-null-sink`: a sink with no device behind it; what plays into it comes out of its
/// monitor ports.
final class NullSinkSpec extends VirtualNodeSpec {
  const NullSinkSpec({
    required super.name,
    required super.channelMap,
    super.description,
    super.rate,
    super.resampleDisable,
    super.extraProperties,
    this.tcpServerPort,
    this.forRtp = false,
  });

  /// Property of the null sinks with [forRtp].
  static const rtpProperty = 'pipewire-gui.rtp';

  /// Port of the [TcpServerSpec] this sink is made for: its clients play into it.
  final int? tcpServerPort;

  /// The sink is made for the RTP sender or receiver loaded after it, that names it in its
  /// arguments (`source=<name>.monitor`, `sink=<name>`).
  final bool forRtp;

  @override
  String get moduleName => 'module-null-sink';

  @override
  List<String> get moduleArguments => [
    'sink_name=$name',
    'sink_properties=${_properties(tcpServerPort: tcpServerPort, forRtp: forRtp)}',
    ..._channelArguments,
    if (rate case final int explicit) 'rate=$explicit',
  ];
}

/// `module-remap-sink`: a virtual sink forwarding to an output through a loopback. Its output
/// stream (`output.<name>`) is `node.passive` (module default): when nothing plays into the sink
/// the device is not kept busy, so it can change rate.
final class LoopbackSinkSpec extends VirtualNodeSpec {
  const LoopbackSinkSpec({
    required super.name,
    required super.channelMap,
    super.description,
    super.rate,
    super.resampleDisable,
    super.extraProperties,
    this.output,
    this.outputChannelMap,
    this.remix = true,
  });

  /// `node.name` of the sink to play into; null → the default sink (follows it when it changes).
  final String? output;

  /// Channel positions of the output stream; null → same as [channelMap]. Same channel count.
  final List<String>? outputChannelMap;

  /// Up/down-mix between the two channel maps when they differ.
  final bool remix;

  @override
  String get moduleName => 'module-remap-sink';

  @override
  List<String> get moduleArguments => [
    'sink_name=$name',
    'sink_properties=${_properties(audioRate: rate)}',
    if (output case final String sink) _argument('master', sink),
    ..._channelArguments,
    if (outputChannelMap case final List<String> map) 'master_channel_map=${map.join(',')}',
    if (!remix) 'remix=no',
  ];
}

/// `module-remap-source`: a virtual source recording from a source or from a sink monitor
/// (`<sink name>.monitor`). Its capture stream (`input.<name>`) is `node.passive` (module default).
final class CaptureSpec extends VirtualNodeSpec {
  const CaptureSpec({
    required super.name,
    required super.channelMap,
    super.description,
    super.rate,
    super.resampleDisable,
    super.extraProperties,
    this.input,
    this.inputChannelMap,
    this.remix = true,
  });

  /// `node.name` of the source, or `<sink name>.monitor`; null → the default source.
  final String? input;

  /// Channel positions of the capture stream; null → same as [channelMap]. Same channel count.
  final List<String>? inputChannelMap;

  /// Up/down-mix between the two channel maps when they differ.
  final bool remix;

  @override
  String get moduleName => 'module-remap-source';

  @override
  List<String> get moduleArguments => [
    'source_name=$name',
    'source_properties=${_properties(audioRate: rate)}',
    if (input case final String source) _argument('master', source),
    ..._channelArguments,
    if (inputChannelMap case final List<String> map) 'master_channel_map=${map.join(',')}',
    if (!remix) 'remix=no',
  ];
}

/// `module-tunnel-sink`: a sink that plays into a sink of another machine, through the TCP server
/// of its pipewire-pulse ([TcpServerSpec]). Loading it fails when the server cannot be reached or
/// has no [remoteSink]; the node goes away when the connection drops.
/// The tunnel has a fixed rate, it never follows the graph: `resample.disable` is not for it.
final class TcpClientSpec extends VirtualNodeSpec {
  const TcpClientSpec({
    required super.name,
    required super.channelMap,
    required this.host,
    super.description,
    super.rate = defaultRate,
    super.extraProperties,
    this.port = TcpServerSpec.defaultPort,
    this.remoteSink,
    this.format = PulseSampleFormat.s16le,
    this.latencyMs,
  });

  /// Rate the module uses when `rate=` is missing.
  static const defaultRate = 48000;

  /// IPv4 address or host name of the server.
  final String host;

  final int port;

  /// `node.name` of the sink of the server to play into; null → its default sink.
  final String? remoteSink;

  /// Sample format on the network.
  final PulseSampleFormat format;

  /// Buffer on the server, in milliseconds; null → module default (200).
  final int? latencyMs;

  @override
  String get moduleName => 'module-tunnel-sink';

  @override
  List<String> get moduleArguments => [
    _argument('server', 'tcp:$host:$port'),
    if (remoteSink case final String sink) _argument('sink', sink),
    'sink_name=$name',
    'sink_properties=${_properties()}',
    'format=${format.name}',
    if (rate case final int fixed) 'rate=$fixed',
    ..._channelArguments,
    if (latencyMs case final int latency) 'latency_msec=$latency',
  ];
}

/// `key=value`, the value quoted only when the parser would split it.
String _argument(String key, String value) {
  if (value.contains(RegExp(r'''[\s"'\\]'''))) {
    return '$key=${_quoted(value, '"')}';
  }
  return '$key=$value';
}

/// [value] between [quote]s, with `\` and [quote] escaped by a backslash.
String _quoted(String value, String quote) => '$quote${value.replaceAll(r'\', r'\\').replaceAll(quote, '\\$quote')}$quote';
