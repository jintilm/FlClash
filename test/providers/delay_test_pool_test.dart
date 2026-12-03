import 'dart:async';
import 'dart:convert';

import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/models/models.dart';
import 'package:fl_clash/providers/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'updates the shared pool without replacing active or queued work',
    () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      final settings = container.read(appSettingProvider.notifier);
      settings.update((state) => state.copyWith(delayTestConcurrency: 1));
      final pool = container.read(delayTestPoolProvider);
      final gate = Completer<void>();
      final first = pool.run(() => gate.future);
      var secondStarted = false;
      final second = pool.run(() async => secondStarted = true);
      expect(secondStarted, isFalse);
      settings.update((state) => state.copyWith(delayTestConcurrency: 4));
      await container.pump();
      await second;
      expect(container.read(delayTestPoolProvider), same(pool));
      expect(pool.activeCount, 1);
      gate.complete();
      await first;
      expect(pool.activeCount, 0);
    },
  );

  test('bounds restored settings at the admission point', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final settings = container.read(appSettingProvider.notifier);
    settings.update((state) => state.copyWith(delayTestConcurrency: 1000));
    expect(
      container.read(delayTestPoolProvider).concurrency,
      maxConcurrentDelayTests,
    );
    settings.update((state) => state.copyWith(delayTestConcurrency: -1));
    expect(container.read(delayTestPoolProvider).concurrency, 1);
  });

  test('older settings receive defaults while explicit values survive', () {
    expect(
      AppSettingProps.fromJson({}).delayTestConcurrency,
      defaultDelayTestConcurrency,
    );
    final restored = AppSettingProps.fromJson({
      'delayTestTimeout': 8000,
      'delayTestConcurrency': 4,
    });
    expect(restored.delayTestTimeout, 8000);
    expect(restored.delayTestConcurrency, 4);
    expect(
      AppSettingProps.fromJson(jsonDecode(jsonEncode(restored))),
      restored,
    );
  });

  test(
    'RPC guard covers both slot admission and the longest selectable probe',
    () {
      for (final timeout in delayTestTimeoutOptions) {
        expect(
          delayTestGuardFor(timeout),
          greaterThan(Duration(milliseconds: timeout * 2)),
        );
      }
    },
  );
}
