import 'package:flutter_test/flutter_test.dart';
import 'package:zlt_x28/http/session_guard.dart';

void main() {
  test('SessionGuard notifies once until reset', () async {
    final events = <void>[];
    final subscription = SessionGuard.onExpired.listen((_) {
      events.add(null);
    });

    SessionGuard.reset();
    SessionGuard.notifyExpired();
    SessionGuard.notifyExpired();
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(events.length, 1);

    SessionGuard.reset();
    SessionGuard.notifyExpired();
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(events.length, 2);

    await subscription.cancel();
    SessionGuard.reset();
  });
  test('suppressed guard stays silent until unsuppressed', () async {
    final events = <void>[];
    final subscription = SessionGuard.onExpired.listen((_) {
      events.add(null);
    });

    SessionGuard.reset();
    SessionGuard.suppress();
    SessionGuard.notifyExpired();
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(events, isEmpty);

    SessionGuard.unsuppress();
    SessionGuard.notifyExpired();
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(events.length, 1);

    await subscription.cancel();
    SessionGuard.reset();
  });
}
