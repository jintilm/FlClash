import 'package:fl_clash/common/common.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'config.dart';

part 'generated/delay_test.g.dart';

@Riverpod(keepAlive: true)
TaskPool delayTestPool(Ref ref) {
  final pool = TaskPool(defaultDelayTestConcurrency);
  ref.listen(appSettingProvider.select((state) => state.delayTestConcurrency), (
    _,
    value,
  ) {
    pool.concurrency = value.clamp(1, maxConcurrentDelayTests);
  }, fireImmediately: true);
  return pool;
}
