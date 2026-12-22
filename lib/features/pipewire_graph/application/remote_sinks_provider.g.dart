// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'remote_sinks_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Sinks of the machine whose TCP server is at [host]:[port]. While it cannot be reached Riverpod
/// retries: the sinks show up when the server does.

@ProviderFor(remoteSinks)
final remoteSinksProvider = RemoteSinksFamily._();

/// Sinks of the machine whose TCP server is at [host]:[port]. While it cannot be reached Riverpod
/// retries: the sinks show up when the server does.

final class RemoteSinksProvider
    extends
        $FunctionalProvider<
          AsyncValue<IList<PwRemoteSink>>,
          IList<PwRemoteSink>,
          FutureOr<IList<PwRemoteSink>>
        >
    with
        $FutureModifier<IList<PwRemoteSink>>,
        $FutureProvider<IList<PwRemoteSink>> {
  /// Sinks of the machine whose TCP server is at [host]:[port]. While it cannot be reached Riverpod
  /// retries: the sinks show up when the server does.
  RemoteSinksProvider._({
    required RemoteSinksFamily super.from,
    required (String, int) super.argument,
  }) : super(
         retry: null,
         name: r'remoteSinksProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$remoteSinksHash();

  @override
  String toString() {
    return r'remoteSinksProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<IList<PwRemoteSink>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<IList<PwRemoteSink>> create(Ref ref) {
    final argument = this.argument as (String, int);
    return remoteSinks(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is RemoteSinksProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$remoteSinksHash() => r'8171a2452f7e6f5d3a2c181263fa193f3614cbea';

/// Sinks of the machine whose TCP server is at [host]:[port]. While it cannot be reached Riverpod
/// retries: the sinks show up when the server does.

final class RemoteSinksFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<IList<PwRemoteSink>>,
          (String, int)
        > {
  RemoteSinksFamily._()
    : super(
        retry: null,
        name: r'remoteSinksProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Sinks of the machine whose TCP server is at [host]:[port]. While it cannot be reached Riverpod
  /// retries: the sinks show up when the server does.

  RemoteSinksProvider call(String host, int port) =>
      RemoteSinksProvider._(argument: (host, port), from: this);

  @override
  String toString() => r'remoteSinksProvider';
}
