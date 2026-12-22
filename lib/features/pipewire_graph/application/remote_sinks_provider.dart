import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:pipewire_gui/features/pipewire_graph/data/pipewire_repository.dart';
import 'package:pipewire_gui/features/pipewire_graph/domain/models/pw_remote_sink.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'remote_sinks_provider.g.dart';

/// The address is still being typed: nothing is contacted until it stays the same for this long.
const _quietTime = Duration(milliseconds: 500);

/// Sinks of the machine whose TCP server is at [host]:[port]. While it cannot be reached Riverpod
/// retries: the sinks show up when the server does.
@riverpod
Future<IList<PwRemoteSink>> remoteSinks(Ref ref, String host, int port) async {
  final repository = ref.watch(pipewireRepositoryProvider);
  var disposed = false;
  ref.onDispose(() => disposed = true);
  await Future<void>.delayed(_quietTime);
  if (!disposed) {
    return repository.fetchRemoteSinks(host, port);
  }
  return const IListConst<PwRemoteSink>([]);
}
