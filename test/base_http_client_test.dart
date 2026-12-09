import 'package:flutter_test/flutter_test.dart';
import 'package:zlt_x28/http/base_http_client.dart';

void main() {
  test('commandData includes token only for POST with a token', () {
    final client = BaseHttpClient(host: '192.168.70.1');
    client.setSession(sessionId: 'session123', token: 'token123');

    final post = client.commandData(cmd: 213, method: 'POST');
    expect(post['token'], 'token123');
    expect(post['sessionId'], 'session123');

    final get = client.commandData(cmd: 213, method: 'GET');
    expect(get.containsKey('token'), isFalse);
  });

  test('explicit token in extra wins over client token', () {
    final client = BaseHttpClient(host: '192.168.70.1');
    client.setSession(sessionId: 'session123', token: 'token123');

    final post = client.commandData(
      cmd: 100,
      method: 'POST',
      extra: <String, dynamic>{'token': 'fresh-token'},
    );
    expect(post['token'], 'fresh-token');
  });

  test('no token key when client token is empty', () {
    final client = BaseHttpClient(host: '192.168.70.1');
    client.setSession(sessionId: 'session123');

    final post = client.commandData(cmd: 213, method: 'POST');
    expect(post.containsKey('token'), isFalse);
  });
}
