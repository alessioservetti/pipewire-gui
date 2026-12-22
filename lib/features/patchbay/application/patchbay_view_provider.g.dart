// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'patchbay_view_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Nodes that have ports, with their ports split by direction, rates (own / group / requested,
/// resampling), plus links.
/// Own rate = negotiated `Format.rate` (pw-dump); group rate = rate measured by the PipeWire
/// profiler for the node's driver (pw-top). Notifies only when the resulting view changes:
/// a volume change still produces an equal view.
/// A TCP server, RTP sender or receiver with no node (e.g. a server loaded from a terminal, a
/// receiver still waiting for a sender) is a box too, with no ports: it is only a pactl module,
/// shown to see it and remove it.

@ProviderFor(patchbayView)
final patchbayViewProvider = PatchbayViewProvider._();

/// Nodes that have ports, with their ports split by direction, rates (own / group / requested,
/// resampling), plus links.
/// Own rate = negotiated `Format.rate` (pw-dump); group rate = rate measured by the PipeWire
/// profiler for the node's driver (pw-top). Notifies only when the resulting view changes:
/// a volume change still produces an equal view.
/// A TCP server, RTP sender or receiver with no node (e.g. a server loaded from a terminal, a
/// receiver still waiting for a sender) is a box too, with no ports: it is only a pactl module,
/// shown to see it and remove it.

final class PatchbayViewProvider
    extends $FunctionalProvider<PatchbayView, PatchbayView, PatchbayView>
    with $Provider<PatchbayView> {
  /// Nodes that have ports, with their ports split by direction, rates (own / group / requested,
  /// resampling), plus links.
  /// Own rate = negotiated `Format.rate` (pw-dump); group rate = rate measured by the PipeWire
  /// profiler for the node's driver (pw-top). Notifies only when the resulting view changes:
  /// a volume change still produces an equal view.
  /// A TCP server, RTP sender or receiver with no node (e.g. a server loaded from a terminal, a
  /// receiver still waiting for a sender) is a box too, with no ports: it is only a pactl module,
  /// shown to see it and remove it.
  PatchbayViewProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'patchbayViewProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$patchbayViewHash();

  @$internal
  @override
  $ProviderElement<PatchbayView> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PatchbayView create(Ref ref) {
    return patchbayView(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PatchbayView value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PatchbayView>(value),
    );
  }
}

String _$patchbayViewHash() => r'196940baf3dbfd15ed2ca92bf39297e409553be7';
