// 如果task正在进行，新的直接返回false
mixin BusyCall {
  final _calling = <dynamic>{};

  Future<(bool, T?)> busyCall<T>(
    dynamic key,
    Future<T> Function() task,
  ) async {
    if (_calling.contains(key)) {
      return (false, null);
    }
    try {
      _calling.add(key);
      final result = await task();
      return (true, result);
    } finally {
      // 这里不catch， 外部自行处理
      _calling.remove(key);
    }
  }
}
