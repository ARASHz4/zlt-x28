import 'dart:convert';

import 'package:zlt_x28/models/at_command.dart';
import 'package:zlt_x28/models/command_result.dart';
import 'package:zlt_x28/models/band_lock.dart';
import 'package:zlt_x28/models/cell_lock.dart';
import 'package:zlt_x28/models/neighbor_cell.dart';
import 'package:zlt_x28/models/network_mode.dart';
import 'package:zlt_x28/models/plmn_scan.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/http/api_base.dart';
import 'package:zlt_x28/http/cmd.dart';

class RadioApi extends ApiBase {
  RadioApi(super.client);

  Future<HttpResponse<CommandResult?>> getNetworkSignal() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.networkSignal.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      Cmd.networkSignal.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<NetworkMode?>> getNetworkMode() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.networkMode.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      Cmd.networkMode.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.networkModeResponse(json));
  }

  Future<HttpError?> setNetworkMode({required String networkMode}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.networkMode.value,
          method: 'POST',
          extra: <String, dynamic>{'networkMode': networkMode},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.networkMode.value,
    );
  }

  Future<HttpResponse<BandLock?>> getBandLock() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.bandLock.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      Cmd.bandLock.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.bandLockResponse(json));
  }

  Future<HttpError?> setBandLock({required Map<String, dynamic> data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.bandLock.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.bandLock.value,
    );
  }

  Future<HttpResponse<CellLock?>> getCellLock() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.cellLock.value,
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
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      Cmd.cellLock.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.cellLockResponse(json));
  }

  Future<HttpError?> setCellLock({required Map<String, dynamic> data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.cellLock.value,
          method: 'POST',
          extra: <String, dynamic>{'subcmd': 0, ...data},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.cellLock.value,
    );
  }

  Future<HttpResponse<NeighborCell?>> getNeighborCells() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.neighborCells.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      Cmd.neighborCells.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.neighborCellResponse(json));
  }

  Future<HttpResponse<NeighborCell?>> scanNeighborCells() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.cellScan.value,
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
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      Cmd.cellScan.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.neighborCellResponse(json));
  }

  Future<HttpResponse<AtCommand?>> sendAtCommand({
    required String atCommand,
  }) async {
    final encoded = base64Encode(utf8.encode(atCommand));
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.sendAtCommand.value,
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
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      Cmd.sendAtCommand.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.atCommandResponse(json));
  }

  Future<HttpResponse<CommandResult?>> selectOperator({
    required String plmn,
    String act = '7',
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.plmnScan.value,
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
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      Cmd.plmnScan.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<PlmnScan?>> getPlmnScanList() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.plmnScan.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      Cmd.plmnScan.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.plmnScanResponse(json));
  }

  Future<HttpResponse<PlmnScan?>> scanPlmn() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.plmnScan.value,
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
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      Cmd.plmnScan.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.plmnScanResponse(json));
  }

  Future<HttpResponse<CommandResult?>> getPlmnLock() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.plmnLock.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      Cmd.plmnLock.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setPlmnLock({required Map<String, dynamic> data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.plmnLock.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.plmnLock.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getSimStatus() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.simStatus.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      Cmd.simStatus.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> sendModemPin({required Map<String, dynamic> data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.sendModemPin.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.sendModemPin.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getUnlockSim() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.unlockSim.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      Cmd.unlockSim.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> unlockSim({required Map<String, dynamic> data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.unlockSim.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.unlockSim.value,
    );
  }

  Future<HttpError?> rescanNetwork() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.rescanNetwork.value, method: 'POST'),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.rescanNetwork.value,
    );
  }
}
