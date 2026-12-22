import 'dart:io' show InternetAddress, InternetAddressType;

import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pipewire_gui/core/theme/console_colors.dart';
import 'package:pipewire_gui/core/widgets/console_widgets.dart';
import 'package:pipewire_gui/features/pipewire_graph/application/remote_sinks_provider.dart';
import 'package:pipewire_gui/features/pipewire_graph/domain/models/pulse_module_spec.dart';
import 'package:pipewire_gui/features/pipewire_graph/domain/models/pulse_sample_format.dart';
import 'package:pipewire_gui/features/pipewire_graph/domain/models/pw_remote_sink.dart';
import 'package:pipewire_gui/features/pipewire_graph/domain/models/rtp_receiver_spec.dart';
import 'package:pipewire_gui/features/pipewire_graph/domain/models/rtp_sample_format.dart';
import 'package:pipewire_gui/features/pipewire_graph/domain/models/rtp_sender_spec.dart';
import 'package:pipewire_gui/features/pipewire_graph/domain/models/tcp_server_spec.dart';
import 'package:pipewire_gui/features/pipewire_graph/domain/models/virtual_node_spec.dart';

/// A node to pick in a dropdown: `node.name` (what the module wants) and the label to show.
typedef NodeOption = ({String name, String label});

typedef _ChannelPreset = ({String label, List<String> positions});

enum _Kind { nullSink, loopbackSink, capture, tcpClient, tcpServer, rtpSender, rtpReceiver }

/// Modal to create a virtual node with `pactl load-module`: null sink, loopback sink
/// (module-remap-sink, passive output), capture (module-remap-source), TCP client
/// (module-tunnel-sink), TCP server (module-native-protocol-tcp + the null sink its clients play
/// into), RTP sender (null sink + module-rtp-send) or RTP receiver (null sink + module-rtp-recv).
/// Pops the modules to load on Create, null on Cancel. The exact commands are previewed
/// live.
class CreateNodeDialog extends ConsumerStatefulWidget {
  const CreateNodeDialog({
    super.key,
    required this.sinks,
    required this.sources,
    required this.takenNames,
    required this.takenPorts,
    required this.rtpReceiverRunning,
  });

  /// Outputs for the loopback sink.
  final List<NodeOption> sinks;

  /// Inputs for the capture: sources and sink monitors (`<sink>.monitor`).
  final List<NodeOption> sources;

  /// `node.name` already in use.
  final Set<String> takenNames;

  /// Ports of the running TCP servers.
  final Set<int> takenPorts;

  /// An RTP receiver is already loaded: it hears every sender, there is no use for another one.
  final bool rtpReceiverRunning;

  @override
  ConsumerState<CreateNodeDialog> createState() => _CreateNodeDialogState();
}

class _CreateNodeDialogState extends ConsumerState<CreateNodeDialog> {
  static const _rates = [44100, 48000, 88200, 96000, 176400, 192000];

  static const List<_ChannelPreset> _presets = [
    (label: 'Mono', positions: ['mono']),
    (label: 'Stereo', positions: ['front-left', 'front-right']),
    (label: 'AUX 2', positions: ['aux0', 'aux1']),
    (label: 'AUX 4', positions: ['aux0', 'aux1', 'aux2', 'aux3']),
    (label: '5.1', positions: ['front-left', 'front-right', 'front-center', 'lfe', 'rear-left', 'rear-right']),
    (
      label: '7.1',
      positions: ['front-left', 'front-right', 'front-center', 'lfe', 'rear-left', 'rear-right', 'side-left', 'side-right'],
    ),
  ];

  static final _namePattern = RegExp(r'^[A-Za-z0-9_.\-]+$');

  /// Pulse channel position names (pipewire-pulse format.c).
  static final _positionPattern = RegExp(
    r'^(mono|lfe|(front|rear)-(left|right|center)|side-(left|right)|front-(left|right)-of-center'
    r'|top-center|top-(front|rear)-(left|right|center)|aux([0-9]|[1-5][0-9]|6[0-3]))$',
  );

  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _description = TextEditingController();
  final _customChannels = TextEditingController();
  final _extraProperties = TextEditingController();
  final _host = TextEditingController();
  final _port = TextEditingController();
  final _latency = TextEditingController();
  final _listen = TextEditingController();

  _Kind _kind = _Kind.nullSink;

  /// Null → custom positions typed in [_customChannels].
  _ChannelPreset? _channels = _presets[1];

  /// Output (loopback sink) or input (capture); null → default sink / source.
  String? _target;

  /// Channel map of the output / capture stream; null → same as the node.
  _ChannelPreset? _targetChannels;

  bool _remix = true;
  int? _rate;
  bool _resampleDisable = false;

  /// Sample format of the TCP client.
  PulseSampleFormat _format = PulseSampleFormat.s16le;

  /// Sample format of the RTP sender.
  RtpSampleFormat _rtpFormat = RtpSampleFormat.s16be;

  /// Sinks of the server typed for the TCP client; null until its address is valid.
  AsyncValue<IList<PwRemoteSink>>? _remoteSinks;

  /// Sink picked for the TCP client (name null = default sink of the server); null → none yet.
  ({String? name})? _pickedSink;

  @override
  void dispose() {
    _name.dispose();
    _description.dispose();
    _customChannels.dispose();
    _extraProperties.dispose();
    _host.dispose();
    _port.dispose();
    _latency.dispose();
    _listen.dispose();
    super.dispose();
  }

  List<String> get _channelMap =>
      _channels?.positions ?? [for (final position in _customChannels.text.split(',')) if (position.trim().isNotEmpty) position.trim()];

  /// Presets with the node's channel count: the module requires the same count on both sides.
  List<_ChannelPreset> get _targetPresets => [
    for (final preset in _presets)
      if (preset.positions.length == _channelMap.length) preset,
  ];

  /// [_targetChannels] if still valid for the current channel count.
  _ChannelPreset? get _validTargetChannels => _targetPresets.contains(_targetChannels) ? _targetChannels : null;

  /// Port of the TCP client / server; empty → the default one.
  int get _portNumber => int.tryParse(_port.text.trim()) ?? TcpServerSpec.defaultPort;

  AsyncValue<IList<PwRemoteSink>>? _watchRemoteSinks() {
    final host = _host.text.trim();
    if (_kind == _Kind.tcpClient && _validateHost(host) == null && _validatePort(_port.text) == null) {
      return ref.watch(remoteSinksProvider(host, _portNumber));
    }
    return null;
  }

  /// The picked sink while the server has it, else the node of that TCP server; null → the default
  /// sink of the server.
  String? get _remoteSink {
    final sinks = _remoteSinks?.value ?? const IListConst<PwRemoteSink>([]);
    return switch (_pickedSink) {
      (name: null) => null,
      (name: final String name) when sinks.any((sink) => sink.name == name) => name,
      _ => sinks.where((sink) => sink.tcpServerPort == _portNumber).firstOrNull?.name,
    };
  }

  /// First answer of the server still to come: the sink to play into is not known yet.
  bool get _readingRemoteSinks => switch (_remoteSinks) {
    final AsyncValue<IList<PwRemoteSink>> sinks => !sinks.hasValue && !sinks.hasError,
    null => false,
  };

  /// The rate is the one on the network: neither "Follow graph" nor `resample.disable`.
  bool get _fixedRate => _kind == _Kind.tcpClient || _kind == _Kind.rtpSender;

  bool get _canCreate => !_readingRemoteSinks && !(_kind == _Kind.rtpReceiver && widget.rtpReceiverRunning);

  /// What to load, in order. The TCP server goes before its node (it fails when the port is
  /// taken), the RTP modules after it (they look for the sink when they start).
  List<PulseModuleSpec> _modules() {
    final listen = _listen.text.trim();
    return switch (_kind) {
      _Kind.tcpServer => [TcpServerSpec(port: _portNumber, listen: listen.isNotEmpty ? listen : null), _node()],
      _Kind.rtpSender => [
        _node(),
        RtpSenderSpec(
          sinkName: _name.text.trim(),
          destination: _host.text.trim(),
          channelMap: _channelMap,
          port: int.tryParse(_port.text.trim()),
          rate: _rate ?? RtpSenderSpec.defaultRate,
          format: _rtpFormat,
        ),
      ],
      _Kind.rtpReceiver => [
        _node(),
        RtpReceiverSpec(sinkName: _name.text.trim(), latencyMs: int.tryParse(_latency.text.trim())),
      ],
      _ => [_node()],
    };
  }

  VirtualNodeSpec _node() {
    final name = _name.text.trim();
    final description = _description.text.trim();
    final extra = _extraProperties.text.trim();
    return switch (_kind) {
      // The null sink of an RTP sender follows the graph: only the stream it feeds has a fixed rate.
      _Kind.nullSink || _Kind.tcpServer || _Kind.rtpSender || _Kind.rtpReceiver => NullSinkSpec(
        name: name,
        description: description,
        channelMap: _channelMap,
        rate: _fixedRate ? null : _rate,
        resampleDisable: _resampleDisable && !_fixedRate,
        extraProperties: extra,
        tcpServerPort: _kind == _Kind.tcpServer ? _portNumber : null,
        forRtp: _kind == _Kind.rtpSender || _kind == _Kind.rtpReceiver,
      ),
      _Kind.loopbackSink => LoopbackSinkSpec(
        name: name,
        description: description,
        channelMap: _channelMap,
        rate: _rate,
        resampleDisable: _resampleDisable,
        extraProperties: extra,
        output: _target,
        outputChannelMap: _validTargetChannels?.positions,
        remix: _remix,
      ),
      _Kind.capture => CaptureSpec(
        name: name,
        description: description,
        channelMap: _channelMap,
        rate: _rate,
        resampleDisable: _resampleDisable,
        extraProperties: extra,
        input: _target,
        inputChannelMap: _validTargetChannels?.positions,
        remix: _remix,
      ),
      _Kind.tcpClient => TcpClientSpec(
        name: name,
        description: description,
        channelMap: _channelMap,
        rate: _rate ?? TcpClientSpec.defaultRate,
        extraProperties: extra,
        host: _host.text.trim(),
        port: _portNumber,
        remoteSink: _remoteSink,
        format: _format,
        latencyMs: int.tryParse(_latency.text.trim()),
      ),
    };
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      Navigator.of(context).pop(_modules());
    }
  }

  @override
  Widget build(BuildContext context) {
    _remoteSinks = _watchRemoteSinks();
    return Form(
      key: _formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: ConsoleDialog(
        icon: Icons.add,
        accent: ConsoleColors.accentBright,
        accentBackground: ConsoleColors.accentContainer,
        title: 'New node',
        subtitle: 'Virtual node via pactl load-module, lives until removed',
        actions: [
          ConsoleButton(label: 'Cancel', onPressed: () => Navigator.of(context).pop()),
          ConsoleButton(
            label: 'Create node',
            icon: Icons.add,
            kind: ConsoleButtonKind.primary,
            onPressed: _canCreate ? _submit : null,
          ),
        ],
        children: [
          _kindCards(),
          _nameFields(),
          if (_kind == _Kind.loopbackSink)
            ConsoleField(
              label: 'Output to',
              child: ConsoleSelect<String?>(
                value: _target,
                items: [(null, 'Default sink'), for (final sink in widget.sinks) (sink.name, sink.label)],
                detail: (name) => name,
                onChanged: (value) => setState(() => _target = value),
              ),
            ),
          if (_kind == _Kind.capture)
            ConsoleField(
              label: 'Capture from',
              child: ConsoleSelect<String?>(
                value: _target,
                items: [(null, 'Default source'), for (final source in widget.sources) (source.name, source.label)],
                detail: (name) => name,
                onChanged: (value) => setState(() => _target = value),
              ),
            ),
          if (_kind == _Kind.tcpClient) ...[_clientFields(), _remoteSinkField()],
          if (_kind == _Kind.tcpServer) ...[
            _serverFields(),
            _warning('No password: whoever reaches this port can play to and record from this PipeWire'),
          ],
          if (_kind == _Kind.rtpSender) ...[
            _senderFields(),
            if (widget.rtpReceiverRunning)
              _warning('The running RTP receiver is loaded again after the sender: what it plays stops for about 10 seconds'),
          ],
          if (_kind == _Kind.rtpReceiver) ...[
            _receiverFields(),
            _warning(
              widget.rtpReceiverRunning
                  ? 'An RTP receiver is already running and hears every sender: a second one would only take its place'
                  : 'No password: it plays every RTP sender announced to this machine',
            ),
          ],
          _channelFields(),
          _rateFields(),
          if (_kind == _Kind.tcpClient)
            ConsoleField(
              label: 'Sample format',
              child: ConsoleSegmented<PulseSampleFormat>(
                value: _format,
                items: [for (final format in PulseSampleFormat.values) (format, format.name)],
                onChanged: (value) => setState(() => _format = value),
              ),
            ),
          if (_kind == _Kind.rtpSender)
            ConsoleField(
              label: 'Sample format',
              child: ConsoleSegmented<RtpSampleFormat>(
                value: _rtpFormat,
                items: [for (final format in RtpSampleFormat.values) (format, format.name)],
                onChanged: (value) => setState(() => _rtpFormat = value),
              ),
            ),
          ConsoleField(
            label: 'Extra node properties',
            child: ConsoleTextField(
              controller: _extraProperties,
              mono: true,
              hint: 'key=value key=value  (e.g. node.latency=256/48000)',
              onChanged: (_) => setState(() {}),
            ),
          ),
          _preview(),
        ],
      ),
    );
  }

  /// TCP server: where it listens.
  Widget _serverFields() {
    return Row(
      key: const ValueKey(_Kind.tcpServer),
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Expanded(
          child: ConsoleField(
            label: 'Listen address',
            child: ConsoleTextField(
              controller: _listen,
              mono: true,
              hint: 'Empty = every address',
              validator: _validateListen,
              onChanged: (_) => setState(() {}),
            ),
          ),
        ),
        Expanded(child: _portField(hint: '${TcpServerSpec.defaultPort}')),
      ],
    );
  }

  Widget _warning(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        const Icon(Icons.warning_amber, size: 16, color: ConsoleColors.warning),
        Expanded(child: Text(text, style: consoleHintStyle)),
      ],
    );
  }

  /// RTP sender: the machine to send to.
  Widget _senderFields() {
    return Row(
      key: const ValueKey(_Kind.rtpSender),
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Expanded(
          flex: 2,
          child: ConsoleField(
            label: 'Receiver',
            child: ConsoleTextField(
              controller: _host,
              mono: true,
              hint: '192.168.1.10',
              validator: _validateDestination,
              onChanged: (_) => setState(() {}),
            ),
          ),
        ),
        Expanded(child: _portField(hint: 'Automatic')),
      ],
    );
  }

  /// RTP receiver: everything else comes from the announcement of the sender.
  Widget _receiverFields() {
    return ConsoleField(
      key: const ValueKey(_Kind.rtpReceiver),
      label: 'Latency (ms)',
      hint: 'A sender shows up by itself within about 10 seconds',
      child: ConsoleTextField(
        controller: _latency,
        mono: true,
        hint: '100',
        validator: _validateLatency,
        onChanged: (_) => setState(() {}),
      ),
    );
  }

  /// TCP client: the server to play on.
  Widget _clientFields() {
    return Row(
      key: const ValueKey(_Kind.tcpClient),
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Expanded(
          flex: 2,
          child: ConsoleField(
            label: 'Server',
            child: ConsoleTextField(
              controller: _host,
              mono: true,
              hint: '192.168.1.10',
              validator: _validateHost,
              onChanged: (_) => setState(() {}),
            ),
          ),
        ),
        Expanded(child: _portField(hint: '${TcpServerSpec.defaultPort}')),
        Expanded(
          child: ConsoleField(
            label: 'Latency (ms)',
            child: ConsoleTextField(
              controller: _latency,
              mono: true,
              hint: '200',
              validator: _validateLatency,
              onChanged: (_) => setState(() {}),
            ),
          ),
        ),
      ],
    );
  }

  /// Sinks read from the server; its TCP server node is preselected.
  Widget _remoteSinkField() {
    final sinks = _remoteSinks?.value ?? const IListConst<PwRemoteSink>([]);
    return ConsoleField(
      label: 'Play into',
      hint: _remoteSinksHint(),
      child: ConsoleSelect<String?>(
        value: _remoteSink,
        items: [(null, 'Default sink of the server'), for (final sink in sinks) (sink.name, sink.description)],
        detail: (name) => name,
        onChanged: (value) => setState(() => _pickedSink = (name: value)),
      ),
    );
  }

  String? _remoteSinksHint() => switch (_remoteSinks) {
    null => 'Type the address of the server to read its sinks',
    AsyncValue(:final Object error) => errorSummary(error),
    AsyncValue(hasValue: true) => null,
    _ => 'Reading the sinks of the server…',
  };

  Widget _portField({required String hint}) {
    return ConsoleField(
      label: 'Port',
      child: ConsoleTextField(
        controller: _port,
        mono: true,
        hint: hint,
        validator: _validatePort,
        onChanged: (_) => setState(() {}),
      ),
    );
  }

  Widget _kindCards() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 10,
      children: [
        _kindRow([
          _kindCard(_Kind.nullSink, Icons.speaker, 'Null sink', 'No device behind; audio comes out of its monitor'),
          _kindCard(_Kind.loopbackSink, Icons.repeat, 'Loopback sink', 'Forwards to an output, passive: the DAC can change rate'),
          _kindCard(_Kind.capture, Icons.mic_none, 'Capture', 'Records from a source or a sink monitor'),
        ]),
        _kindRow([
          _kindCard(_Kind.tcpClient, Icons.lan_outlined, 'TCP client', 'Plays on another machine, into a sink of its TCP server'),
          _kindCard(_Kind.tcpServer, Icons.dns_outlined, 'TCP server', 'Receives what the TCP clients play: link it to any output'),
        ]),
        _kindRow([
          _kindCard(_Kind.rtpSender, Icons.upload_outlined, 'RTP sender', 'Sends what plays into it over UDP; lost packets stay lost'),
          _kindCard(_Kind.rtpReceiver, Icons.download_outlined, 'RTP receiver', 'Receives the RTP senders over UDP: link it to any output'),
        ]),
      ],
    );
  }

  Widget _kindRow(List<Widget> cards) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 10,
        children: [for (final card in cards) Expanded(child: card)],
      ),
    );
  }

  Widget _kindCard(_Kind kind, IconData icon, String title, String description) {
    final selected = kind == _kind;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
      side: selected ? const BorderSide(color: ConsoleColors.accentBright, width: 1.5) : const BorderSide(color: ConsoleColors.divider),
    );
    return Semantics(
      selected: selected,
      button: true,
      child: Material(
        color: selected ? ConsoleColors.accentCard : ConsoleColors.panel,
        shape: shape,
        child: InkWell(
          customBorder: shape,
          onTap: () => setState(() {
            _kind = kind;
            _target = null;
          }),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 6,
                    children: [
                      Icon(icon, size: 20, color: selected ? ConsoleColors.accentBright : ConsoleColors.muted),
                      Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: ConsoleColors.text)),
                      Text(description, style: consoleHintStyle),
                    ],
                  ),
                ),
                if (selected)
                  const DecoratedBox(
                    decoration: BoxDecoration(shape: BoxShape.circle, color: ConsoleColors.accentBright),
                    child: Padding(padding: EdgeInsets.all(3), child: Icon(Icons.check, size: 12, color: ConsoleColors.onAccent)),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _nameFields() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Expanded(
          child: ConsoleField(
            label: 'Name',
            child: ConsoleTextField(
              controller: _name,
              mono: true,
              hint: 'Virtual_Sink',
              validator: _validateName,
              onChanged: (_) => setState(() {}),
            ),
          ),
        ),
        Expanded(
          child: ConsoleField(
            label: 'Description',
            child: ConsoleTextField(controller: _description, hint: 'Empty = name', onChanged: (_) => setState(() {})),
          ),
        ),
      ],
    );
  }

  Widget _channelFields() {
    return ConsoleField(
      label: 'Channels',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 10,
        children: [
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final preset in _presets)
                ConsoleToggleChip(
                  label: preset.label,
                  selected: _channels == preset,
                  onSelected: (_) => setState(() => _channels = preset),
                ),
              ConsoleToggleChip(label: 'Custom…', selected: _channels == null, onSelected: (_) => setState(() => _channels = null)),
            ],
          ),
          if (_channels == null)
            ConsoleTextField(
              controller: _customChannels,
              mono: true,
              hint: 'aux0,aux1,aux2',
              validator: _validatePositions,
              onChanged: (_) => setState(() {}),
            ),
          if (_kind == _Kind.loopbackSink || _kind == _Kind.capture)
            Row(
              spacing: 10,
              children: [
                Text(_kind == _Kind.capture ? 'Input map' : 'Output map', style: const TextStyle(fontSize: 12, color: ConsoleColors.muted)),
                Expanded(
                  child: ConsoleSegmented<_ChannelPreset?>(
                    value: _validTargetChannels,
                    items: [(null, 'Same'), for (final preset in _targetPresets) (preset, preset.label)],
                    onChanged: (value) => setState(() => _targetChannels = value),
                  ),
                ),
                const SizedBox(width: 6),
                const Text('Remix', style: TextStyle(fontSize: 12, color: ConsoleColors.text)),
                ConsoleSwitch(value: _remix, label: 'Remix channels', onChanged: (value) => setState(() => _remix = value)),
              ],
            ),
        ],
      ),
    );
  }

  Widget _rateFields() {
    return ConsoleField(
      label: 'Sample rate',
      hint: _fixedRate ? 'Fixed on the network: resampled when the graph runs at another rate' : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          ConsoleSegmented<int?>(
            value: _fixedRate ? _rate ?? TcpClientSpec.defaultRate : _rate,
            mono: true,
            items: [if (!_fixedRate) (null, 'Follow graph'), for (final rate in _rates) (rate, _shortRate(rate))],
            onChanged: (value) => setState(() {
              _rate = value;
              _resampleDisable = _resampleDisable && value == null;
            }),
          ),
          if (!_fixedRate)
            ConsoleSwitchRow(
              title: 'resample.disable',
              monoTitle: true,
              description: _rate == null
                  ? 'Never resample: always run at the graph rate'
                  : 'Not with an explicit rate: the node would fail to start when the graph runs at another rate',
              value: _resampleDisable,
              onChanged: _rate == null ? (value) => setState(() => _resampleDisable = value) : null,
            ),
        ],
      ),
    );
  }

  /// Shell-ready (copy and paste works), keys and values colored.
  Widget _preview() {
    final modules = _modules();
    return ConsoleCodeBlock(
      text: modules.map(_command).join('\n'),
      spans: [
        for (final (index, module) in modules.indexed) ...[
          if (index > 0) const TextSpan(text: '\n'),
          const TextSpan(text: 'pactl load-module '),
          TextSpan(text: module.moduleName, style: const TextStyle(color: ConsoleColors.accentBright)),
          for (final argument in module.moduleArguments) ..._argumentSpans(_shellQuoted(argument)),
        ],
      ],
    );
  }

  String _command(PulseModuleSpec module) => [
    'pactl load-module ${module.moduleName}',
    for (final argument in module.moduleArguments) '    ${_shellQuoted(argument)}',
  ].join(' \\\n');

  /// ` \` + newline + indented `key=value`, key and value colored.
  List<TextSpan> _argumentSpans(String argument) {
    final equals = argument.indexOf('=');
    return [
      const TextSpan(text: ' \\\n    '),
      TextSpan(text: argument.substring(0, equals + 1), style: const TextStyle(color: ConsoleColors.codeKey)),
      TextSpan(text: argument.substring(equals + 1), style: const TextStyle(color: ConsoleColors.codeValue)),
    ];
  }

  /// 44100 → `44.1k`, 48000 → `48k`.
  String _shortRate(int rate) {
    final thousands = rate / 1000;
    if (thousands == thousands.roundToDouble()) {
      return '${thousands.round()}k';
    }
    return '${thousands}k';
  }

  String? _validateName(String? value) {
    final name = value?.trim() ?? '';
    return switch (name) {
      '' => 'Required',
      _ when !_namePattern.hasMatch(name) => 'Only letters, digits, _ . -',
      _ when widget.takenNames.contains(name) => 'A node with this name already exists',
      _ => null,
    };
  }

  String? _validateHost(String? value) {
    final host = value?.trim() ?? '';
    return switch (host) {
      '' => 'Required',
      _ when !_namePattern.hasMatch(host) => 'IPv4 address or host name',
      _ => null,
    };
  }

  /// A single machine: a multicast group would not reach [RtpReceiverSpec].
  String? _validateDestination(String? value) {
    final text = value?.trim() ?? '';
    final address = InternetAddress.tryParse(text);
    final valid = address != null && address.type == InternetAddressType.IPv4 && !address.isMulticast && text != '0.0.0.0';
    return valid ? null : 'IPv4 address of the receiver';
  }

  /// Empty → the default port (TCP) or an automatic one (RTP). A server also needs a port no other server is using.
  String? _validatePort(String? value) {
    final text = value?.trim() ?? '';
    final port = text.isNotEmpty ? int.tryParse(text) : TcpServerSpec.defaultPort;
    return switch (port) {
      final int number when number < 1 || number > 65535 => 'From 1 to 65535',
      final int number when _kind == _Kind.tcpServer && widget.takenPorts.contains(number) => 'A TCP server is already on $number',
      null => 'Not a number',
      _ => null,
    };
  }

  /// Empty → the module default.
  String? _validateLatency(String? value) {
    final text = value?.trim() ?? '';
    final latency = int.tryParse(text);
    final valid = text.isEmpty || (latency != null && latency > 0);
    return valid ? null : 'Milliseconds, above 0';
  }

  /// Empty → every address.
  String? _validateListen(String? value) {
    final address = value?.trim() ?? '';
    final valid = address.isEmpty || InternetAddress.tryParse(address)?.type == InternetAddressType.IPv4;
    return valid ? null : 'IPv4 address of this machine';
  }

  String? _validatePositions(String? value) {
    final positions = [for (final position in (value ?? '').split(',')) if (position.trim().isNotEmpty) position.trim()];
    final unknown = positions.where((position) => !_positionPattern.hasMatch(position)).toList();
    return switch (positions) {
      [] => 'At least one position, comma separated',
      _ when unknown.isNotEmpty => 'Unknown: ${unknown.join(', ')}',
      _ => null,
    };
  }
}

/// Characters the shell would interpret: the argument needs quoting.
final _shellSpecial = RegExp(r'''[\s'"\\$`!*?;&|<>()]''');

/// Characters still special inside double quotes: escaped with a backslash.
final _doubleQuoteSpecial = RegExp(r'[\\"$`]');

/// Double quotes for the shell when needed.
String _shellQuoted(String argument) {
  if (argument.contains(_shellSpecial)) {
    final escaped = argument.replaceAllMapped(_doubleQuoteSpecial, (match) => '\\${match[0]}');
    return '"$escaped"';
  }
  return argument;
}
