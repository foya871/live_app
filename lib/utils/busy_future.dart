// 如果task正在进行，新的直接返回之前的future
mixin BusyFuture {
  final _calling = <dynamic, Future>{};

  Future<T> busyFuture<T>(
    dynamic key,
    Future<T> Function() task,
  ) async {
    final old = _calling[key];
    if (old != null) return old as Future<T>;

    final future = task()..whenComplete(() => _calling.remove(key));
    _calling[key] = future;
    return future;
  }
}
