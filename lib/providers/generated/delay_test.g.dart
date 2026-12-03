// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../delay_test.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(delayTestPool)
final delayTestPoolProvider = DelayTestPoolProvider._();

final class DelayTestPoolProvider
    extends $FunctionalProvider<TaskPool, TaskPool, TaskPool>
    with $Provider<TaskPool> {
  DelayTestPoolProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'delayTestPoolProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$delayTestPoolHash();

  @$internal
  @override
  $ProviderElement<TaskPool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  TaskPool create(Ref ref) {
    return delayTestPool(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TaskPool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TaskPool>(value),
    );
  }
}

String _$delayTestPoolHash() => r'94f49cae7cb8a0afd5ecc45a560087f27a7aa614';
