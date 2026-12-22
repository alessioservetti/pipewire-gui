/// A pipewire-pulse module to load with `pactl load-module <moduleName> <moduleArguments>`: a
/// virtual node, or a server / sender / receiver of the network. Lives until the module is unloaded
/// or pipewire-pulse restarts.
abstract interface class PulseModuleSpec {
  /// pipewire-pulse module name.
  String get moduleName;

  /// Module arguments, `key=value`, one per entry.
  List<String> get moduleArguments;
}
