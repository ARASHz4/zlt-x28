import 'dart:async';

class SessionGuard {
  SessionGuard._();

  static final StreamController<void> _controller =
      StreamController<void>.broadcast();
  static bool _notified = false;

  static Stream<void> get onExpired {
    return _controller.stream;
  }

  static void notifyExpired() {
    if (_notified) {
      return;
    }
    _notified = true;
    if (!_controller.isClosed) {
      _controller.add(null);
    }
  }

  static void reset() {
    _notified = false;
  }
}
