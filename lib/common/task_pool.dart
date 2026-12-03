import 'dart:async';
import 'dart:collection';

class TaskPool {
  TaskPool(int concurrency) : _concurrency = concurrency {
    this.concurrency = concurrency;
  }

  int _concurrency;

  int get concurrency => _concurrency;

  set concurrency(int value) {
    if (value < 1) {
      throw RangeError.range(value, 1, null, 'concurrency');
    }
    _concurrency = value;
    _drain();
  }

  final Queue<Completer<void>> _waiting = Queue();
  int _active = 0;

  int get activeCount => _active;

  int get pendingCount => _waiting.length;

  int get idleSlots =>
      _waiting.isEmpty ? (concurrency - _active).clamp(0, concurrency) : 0;

  void _drain() {
    while (_waiting.isNotEmpty && _active < concurrency) {
      _active++;
      _waiting.removeFirst().complete();
    }
  }

  Future<T> run<T>(Future<T> Function() task) async {
    if (_active >= concurrency || _waiting.isNotEmpty) {
      final waiter = Completer<void>();
      _waiting.add(waiter);
      await waiter.future;
    } else {
      _active++;
    }
    try {
      return await task();
    } finally {
      _active--;
      _drain();
    }
  }
}
