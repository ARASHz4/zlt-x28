import 'dart:convert';

import 'package:zlt_x28/models/at_command_response.dart';
import 'package:zlt_x28/models/band_lock_response.dart';
import 'package:zlt_x28/models/cell_lock_response.dart';
import 'package:zlt_x28/models/neighbor_cell_response.dart';
import 'package:zlt_x28/models/network_mode_response.dart';
import 'package:zlt_x28/models/network_signal_response.dart';
import 'package:zlt_x28/models/operator_select_response.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/http/router_api_base.dart';

class RadioApi extends RouterApiBase {
  RadioApi(super.client);

  Future<HttpResponse<NetworkSignalResponse>> getNetworkSignal() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 205, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(httpErrorFromResponse(response.statusCode, response.data));
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 205);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.networkSignalResponse(json));
  }

  Future<HttpResponse<NetworkModeResponse>> getNetworkMode() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 256, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(httpErrorFromResponse(response.statusCode, response.data));
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 256);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.networkModeResponse(json));
  }

  Future<HttpResponse<NetworkModeResponse>> setNetworkMode({
    required String networkMode,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 256,
          method: 'POST',
          extra: <String, dynamic>{'networkMode': networkMode},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(httpErrorFromResponse(response.statusCode, response.data));
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 256);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.networkModeResponse(json));
  }

  Future<HttpResponse<BandLockResponse>> getBandLock() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 161, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(httpErrorFromResponse(response.statusCode, response.data));
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 161);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.bandLockResponse(json));
  }

  Future<HttpResponse<BandLockResponse>> setBandLock({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 161, method: 'POST', extra: data)),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(httpErrorFromResponse(response.statusCode, response.data));
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 161);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.bandLockResponse(json));
  }

  Future<HttpResponse<CellLockResponse>> getCellLock() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 160,
          method: 'GET',
          extra: <String, dynamic>{'subcmd': 0},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(httpErrorFromResponse(response.statusCode, response.data));
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 160);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.cellLockResponse(json));
  }

  Future<HttpResponse<CellLockResponse>> setCellLock({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 160,
          method: 'POST',
          extra: <String, dynamic>{'subcmd': 0, ...data},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(httpErrorFromResponse(response.statusCode, response.data));
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 160);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.cellLockResponse(json));
  }

  Future<HttpResponse<NeighborCellResponse>> getNeighborCells() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 282, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(httpErrorFromResponse(response.statusCode, response.data));
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 282);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.neighborCellResponse(json));
  }

  Future<HttpResponse<NeighborCellResponse>> scanNeighborCells() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 342,
          method: 'POST',
          extra: <String, dynamic>{'sccan_pci': '1'},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(httpErrorFromResponse(response.statusCode, response.data));
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 342);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.neighborCellResponse(json));
  }

  Future<HttpResponse<AtCommandResponse>> sendAtCommand({
    required String atCommand,
  }) async {
    final encoded = base64Encode(utf8.encode(atCommand));
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 270,
          method: 'POST',
          extra: <String, dynamic>{'atInfo': encoded},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(httpErrorFromResponse(response.statusCode, response.data));
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 270);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.atCommandResponse(json));
  }

  Future<HttpResponse<OperatorSelectResponse>> selectOperator({
    required String plmn,
    String act = '7',
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 228,
          method: 'POST',
          extra: <String, dynamic>{
            'plmn_select_cmd': '4',
            'plmn': plmn,
            'act': act,
          },
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(httpErrorFromResponse(response.statusCode, response.data));
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 228);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.operatorSelectResponse(json));
  }
}
