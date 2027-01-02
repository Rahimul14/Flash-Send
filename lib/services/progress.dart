class Progress {
  Progress(this.name, this.total);
  final String name;
  final int total;
  int done = 0;
  String status = 'Waiting...';
  final _watch = Stopwatch();
  int _lastUpdate = 0;

  double get fraction => total == 0 ? 1 : done / total;
  double get speed => _watch.elapsedMilliseconds == 0
      ? 0
      : done * 1000 / _watch.elapsedMilliseconds;

  void start() {
    status = 'Transferring...';
    _watch.start();
  }

  /// Returns true when the UI should refresh (at most 10 times a second).
  bool add(int bytes) {
    done += bytes;
    final now = _watch.elapsedMilliseconds;
    if (now - _lastUpdate < 100 && done < total) return false;
    _lastUpdate = now;
    return true;
  }

  void finish(String result) {
    status = result;
    _watch.stop();
  }
}
