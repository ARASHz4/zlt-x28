import 'dart:async';

class SessionGuard {
  SessionGuard._();

  static final StreamController<void> _controller =
      StreamController<void>.broadcast();
  static bool _notified = false;
  static int _suppressedCount = 0;

  static Stream<void> get onExpired {
    return _controller.stream;
  }

  static bool get isSuppressed {
    return _suppressedCount > 0;
  }

  static void suppress() {
    _suppressedCount++;
  }

  static void unsuppress() {
    if (_suppressedCount > 0) {
      _suppressedCount--;
    }
  }

  static void notifyExpired() {
    if (isSuppressed || _notified) {
      return;
    }
    _notified = true;
    if (!_controller.isClosed) {
      _controller.add(null);
    }
  }

  static void reset() {
    _notified = false;
    _suppressedCount = 0;
  }
}
