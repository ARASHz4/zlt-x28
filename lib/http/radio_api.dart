import 'dart:convert';

import 'package:zlt_x28/models/at_command.dart';
import 'package:zlt_x28/models/band_lock.dart';
import 'package:zlt_x28/models/cell_lock.dart';
import 'package:zlt_x28/models/neighbor_cell.dart';
import 'package:zlt_x28/models/network_mode.dart';
import 'package:zlt_x28/models/network_signal.dart';
import 'package:zlt_x28/models/operator_select.dart';
import 'package:zlt_x28/models/modem_pin.dart';
import 'package:zlt_x28/models/plmn_lock.dart';
import 'package:zlt_x28/models/plmn_scan.dart';
import 'package:zlt_x28/models/rescan_network.dart';
import 'package:zlt_x28/models/sim_status.dart';
import 'package:zlt_x28/models/unlock_sim.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/http/router_api_base.dart';

class RadioApi extends RouterApiBase {
  RadioApi(super.client);

  Future<HttpResponse<NetworkSignal>> getNetworkSignal() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 205, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 205);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.networkSignalResponse(json));
  }

  Future<HttpResponse<NetworkMode>> getNetworkMode() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 256, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 256);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.networkModeResponse(json));
  }

  Future<HttpResponse<NetworkMode>> setNetworkMode({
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
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 256);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.networkModeResponse(json));
  }

  Future<HttpResponse<BandLock>> getBandLock() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 161, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 161);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.bandLockResponse(json));
  }

  Future<HttpResponse<BandLock>> setBandLock({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 161, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 161);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.bandLockResponse(json));
  }

  Future<HttpResponse<CellLock>> getCellLock() async {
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
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 160);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.cellLockResponse(json));
  }

  Future<HttpResponse<CellLock>> setCellLock({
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
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 160);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.cellLockResponse(json));
  }

  Future<HttpResponse<NeighborCell>> getNeighborCells() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 282, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 282);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.neighborCellResponse(json));
  }

  Future<HttpResponse<NeighborCell>> scanNeighborCells() async {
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
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 342);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.neighborCellResponse(json));
  }

  Future<HttpResponse<AtCommand>> sendAtCommand({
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
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 270);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.atCommandResponse(json));
  }

  Future<HttpResponse<OperatorSelect>> selectOperator({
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
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 228);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.operatorSelectResponse(json));
  }

  Future<HttpResponse<PlmnScan>> getPlmnScanList() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 228, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 228);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.plmnScanResponse(json));
  }

  Future<HttpResponse<PlmnScan>> scanPlmn() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 228,
          method: 'POST',
          extra: <String, dynamic>{'sccan_plmn': '1'},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 228);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.plmnScanResponse(json));
  }

  Future<HttpResponse<PlmnLock>> getPlmnLock() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 219, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 219);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.plmnLockResponse(json));
  }

  Future<HttpResponse<PlmnLock>> setPlmnLock({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 219, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 219);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.plmnLockResponse(json));
  }

  Future<HttpResponse<SimStatus>> getSimStatus() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 134, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 134);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.simStatusResponse(json));
  }

  Future<HttpResponse<ModemPin>> sendModemPin({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 51, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 51);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.modemPinResponse(json));
  }

  Future<HttpResponse<UnlockSim>> getUnlockSim() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 340, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 340);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.unlockSimResponse(json));
  }

  Future<HttpResponse<UnlockSim>> unlockSim({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 340, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 340);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.unlockSimResponse(json));
  }

  Future<HttpResponse<RescanNetwork>> rescanNetwork() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 288, method: 'POST')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 288);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.rescanNetworkResponse(json));
  }
}
