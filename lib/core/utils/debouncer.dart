import 'dart:async';
import 'dart:ui';

class Debouncer {
  Debouncer({
    this.duration = const Duration(milliseconds: 300),
  });

  final Duration duration;
  Timer? _timer;

  void call(VoidCallback action) {
    _timer?.cancel();
    _timer = Timer(duration, action);
  }

  void cancel() {
    _timer?.cancel();
  }

  bool get isActive => _timer?.isActive ?? false;
}
