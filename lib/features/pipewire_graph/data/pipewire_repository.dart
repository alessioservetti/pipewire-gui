import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:pipewire_gui/core/providers/core_providers.dart';
import 'package:pipewire_gui/features/pipewire_graph/data/dto/pactl_module_dto.dart';
import 'package:pipewire_gui/features/pipewire_graph/data/services/pipewire_cli_service.dart';
import 'package:pipewire_gui/features/pipewire_graph/data/transformers/pw_graph_transformer.dart';
import 'package:pipewire_gui/features/pipewire_graph/domain/models/clock_settings.dart';
import 'package:pipewire_gui/features/pipewire_graph/domain/models/graph_snapshot.dart';
import 'package:pipewire_gui/features/pipewire_graph/domain/models/node_owner.dart';
import 'package:pipewire_gui/features/pipewire_graph/domain/models/pulse_module_spec.dart';
import 'package:pipewire_gui/features/pipewire_graph/domain/models/pw_remote_sink.dart';
import 'package:pipewire_gui/features/pipewire_graph/domain/models/rtp_receiver_spec.dart';
import 'package:pipewire_gui/features/pipewire_graph/domain/models/rtp_sender_spec.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'pipewire_repository.g.dart';

@Riverpod(keepAlive: true)
PipewireRepository pipewireRepository(Ref ref) =>
    PipewireRepository(PipewireCliService(ref.watch(commandRunnerProvider)));

/// Single entry point to read and change the PipeWire graph.
class PipewireRepository {
  const PipewireRepository(this._service);

  final PipewireCliService _service;

  /// `pw-dump` and `pactl` run in parallel.
  Future<GraphSnapshot> fetchGraph() async {
    final modules = _pulseModules();
    final objects = await _service.dump();
    return PwGraphTransformer.toSnapshot(objects, await modules);
  }

  /// Graph rate of every active driver (driver id → rate), live from the PipeWire profiler.
  Stream<IMap<int, int>> watchDriverRates() => _service.driverRates().map((rates) => rates.lock);

  /// Sinks of the machine whose TCP server is at [host]:[port].
  Future<IList<PwRemoteSink>> fetchRemoteSinks(String host, int port) async =>
      PwGraphTransformer.toRemoteSinks(await _service.remoteSinks('tcp:$host:$port'));

  /// [volume] in wpctl scale, 1.0 = 100%.
  Future<void> setVolume(int nodeId, double volume) =>
      _service.wpctl(['set-volume', '$nodeId', volume.toStringAsFixed(3)]);

  Future<void> toggleMute(int nodeId) =>
      _service.wpctl(['set-mute', '$nodeId', 'toggle']);

  Future<void> setDefault(int nodeId) =>
      _service.wpctl(['set-default', '$nodeId']);

  Future<void> setProfile(int deviceId, int profileIndex) =>
      _service.wpctl(['set-profile', '$deviceId', '$profileIndex']);

  Future<void> link(int outputPortId, int inputPortId) =>
      _service.pwLink(['$outputPortId', '$inputPortId']);

  Future<void> unlink(int linkId) => _service.pwLink(['-d', '$linkId']);

  /// `pactl load-module <module> <args>` for each of [modules], in order: they live until they are
  /// unloaded or pipewire-pulse restarts. When one fails the ones before it are unloaded.
  /// A new RTP sender also reloads the RTP receivers, see [_reloadRtpReceivers].
  Future<void> createNode(List<PulseModuleSpec> modules) async {
    final loaded = <String>[];
    try {
      for (final spec in modules) {
        final index = await _service.pactl(['load-module', spec.moduleName, ...spec.moduleArguments]);
        loaded.add(index.trim());
      }
    } on Exception {
      for (final index in loaded) {
        await _service.pactl(['unload-module', index]);
      }
      rethrow;
    }
    if (modules.any((spec) => spec is RtpSenderSpec)) {
      await _reloadRtpReceivers();
    }
  }

  /// Every RTP sender and receiver opens the SAP port (UDP 9875) and an announcement only reaches
  /// the last one that did: a sender loaded after a receiver leaves it deaf. Loading the receiver
  /// again, with the same arguments, puts it back last.
  Future<void> _reloadRtpReceivers() async {
    for (final module in await _service.pulseModules()) {
      if (module.name == RtpReceiverSpec.name) {
        await _service.pactl(['unload-module', '${module.index}']);
        await _service.pactl(['load-module', module.name, module.argument]);
      }
    }
  }

  /// Removes every node kept alive by [owner]:
  /// - pactl module → `pactl unload-module <index>`;
  /// - TCP server, RTP sender / receiver → the same for that module, then for its null sink;
  /// - pw-loopback → `pw-cli destroy <client id>`: the process gets disconnected and exits
  ///   (its loopback module tears down on the lost connection, pw-loopback quits with it).
  Future<void> removeNodes(NodeOwner owner) async {
    switch (owner) {
      case ModuleOwner(:final module):
        await _service.pactl(['unload-module', '${module.index}']);
      case NetworkNodeOwner(:final network, :final node):
        await _service.pactl(['unload-module', '${network.index}']);
        await _service.pactl(['unload-module', '${node.index}']);
      case LoopbackProcessOwner(:final clientId):
        await _service.pwCli(['destroy', '$clientId']);
    }
  }

  /// `pw-metadata -n settings 0 <key> <value>`: applied live by PipeWire, nothing restarts.
  /// Null writes 0: automatic (force-*) or back to the PipeWire config value. Runtime only: a
  /// PipeWire restart goes back to the config.
  Future<void> setClockSetting(ClockSetting setting, int? value) =>
      _service.pwMetadata(['-n', 'settings', '0', setting.key, '${value ?? 0}']);

  /// `clock.allowed-rates` as `[ 44100, 48000 ]`; an empty list goes back to the config value.
  Future<void> setAllowedRates(List<int> rates) =>
      _service.pwMetadata(['-n', 'settings', '0', 'clock.allowed-rates', '[ ${rates.join(', ')} ]']);

  /// Module arguments are optional data: without pactl (pulseaudio-utils)
  /// or pipewire-pulse the graph still loads, just without them.
  Future<List<PactlModuleDto>> _pulseModules() async {
    try {
      return await _service.pulseModules();
    } on Exception {
      return const [];
    }
  }
}
