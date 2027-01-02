import 'package:flutter/foundation.dart';
import 'progress.dart';

/// What the transfer screen shows.
class TransferState extends ChangeNotifier {
  Progress? current;
  int count = 1, total = 0, before = 0;
  bool finished = false, failed = false;
  final watch = Stopwatch();

  int get done => before + (current?.done ?? 0);
  double get fraction => total == 0 ? 0 : (done / total).clamp(0, 1);
  double get speed => current?.speed ?? 0;
  int get eta => speed == 0 ? 0 : ((total - done) / speed).ceil();

  void begin(int files, int bytes) {
    current = null;
    count = files;
    total = bytes;
    before = 0;
    finished = failed = false;
    watch
      ..reset()
      ..start();
  }

  void show(Progress p) {
    if (current != p) before += current?.done ?? 0;
    current = p;
    notifyListeners();
  }

  void end({bool error = false}) {
    finished = true;
    failed = error;
    watch.stop();
    notifyListeners();
  }
}

String mb(num bytes) => '${(bytes / 1048576).toStringAsFixed(1)} MB';
String clock(int s) =>
    '${(s ~/ 60).toString().padLeft(2, '0')}:${(s % 60).toString().padLeft(2, '0')}';
