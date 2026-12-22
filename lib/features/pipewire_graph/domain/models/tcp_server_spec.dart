import 'package:pipewire_gui/features/pipewire_graph/domain/models/pulse_module_spec.dart';

/// `module-native-protocol-tcp`: opens pipewire-pulse to the network, for the tunnels of other
/// machines (`TcpClientSpec`). pipewire-pulse asks for no password.
/// The module creates no node, each connected client shows up as a stream: the node to link is a
/// null sink loaded with it (`NullSinkSpec.tcpServerPort`), the clients play into that.
final class TcpServerSpec implements PulseModuleSpec {
  const TcpServerSpec({this.port = defaultPort, this.listen});

  static const name = 'module-native-protocol-tcp';

  /// Port of the pulse protocol, used by the module when `port=` is missing.
  static const defaultPort = 4713;

  /// Property of the null sink made for a server: the port of that server.
  static const portProperty = 'pipewire-gui.tcp-server.port';

  final int port;

  /// Local IPv4 address to listen on; null → every address.
  final String? listen;

  @override
  String get moduleName => name;

  @override
  List<String> get moduleArguments => [
    'port=$port',
    if (listen case final String address) 'listen=$address',
  ];
}
