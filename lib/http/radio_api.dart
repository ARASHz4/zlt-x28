import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:zlt_x28/models/at_command.dart';
import 'package:zlt_x28/models/command_result.dart';
import 'package:zlt_x28/models/band_lock.dart';
import 'package:zlt_x28/models/card_type.dart';
import 'package:zlt_x28/models/cell_lock.dart';
import 'package:zlt_x28/models/cell_lock_5g.dart';
import 'package:zlt_x28/models/neighbor_cell.dart';
import 'package:zlt_x28/models/pci_scan.dart';
import 'package:zlt_x28/models/phy_cell_lock.dart';
import 'package:zlt_x28/models/network_mode.dart';
import 'package:zlt_x28/models/plmn_scan.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/http/api_base.dart';
import 'package:zlt_x28/http/cmd.dart';
import 'package:zlt_x28/models/network_signal.dart';
import 'package:zlt_x28/models/plmn_lock.dart';
import 'package:zlt_x28/models/sim_status.dart';
import 'package:zlt_x28/models/unlock_sim.dart';
import 'package:zlt_x28/parse_json/radio_parse_json.dart';
import 'package:zlt_x28/models/modem_pin_request.dart';

class RadioApi extends ApiBase {
  RadioApi(super.client);

  final RadioParseJson parse = RadioParseJson();

  Future<HttpResponse<NetworkSignal?>> getNetworkSignal() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.networkSignal.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.networkSignal.value,
      parse.networkSignalResponse,
    );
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
        HttpError.fromJson(response.statusCode ?? 1000, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 1000,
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
        HttpError.fromJson(response.statusCode ?? 1000, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 1000,
      json,
      Cmd.bandLock.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.bandLockResponse(json));
  }

  Future<HttpError?> setBandLock({
    required bool band4gEnabled,
    required String lock4gBand,
    required bool band5gEnabled,
    required String lock5gBand,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.bandLock.value,
          method: 'POST',
          extra: <String, dynamic>{
            'band4gRadio': band4gEnabled ? '1' : '0',
            'lock4gBand': lock4gBand,
            'band5gRadio': band5gEnabled ? '1' : '0',
            'lock5gBand': lock5gBand,
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.bandLock.value,
    );
  }

  Future<HttpResponse<PhyCellLock?>> getCellLock() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.cellLock.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.cellLock.value,
      parse.phyCellLockResponse,
    );
  }

  Future<HttpError?> setCellLock({required CellLock data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.cellLock.value,
          method: 'POST',
          extra: <String, dynamic>{'subcmd': 0, ...data.toJson()},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.cellLock.value,
    );
  }

  Future<HttpError?> setCellLock5g({required CellLock5g data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.cellLock.value,
          method: 'POST',
          extra: <String, dynamic>{'subcmd': 1, ...data.toJson()},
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
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.neighborCells.value,
      parse.neighborCellResponse,
    );
  }

  Future<HttpResponse<PciScan?>> scanNeighborCells({
    bool scanAll = false,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.cellScan.value,
          method: 'POST',
          extra: scanAll
              ? <String, dynamic>{'sccan_pci': '1'}
              : <String, dynamic>{},
        ),
      ),
      // The web panel waits up to 200 seconds for a scan result.
      options: Options(receiveTimeout: const Duration(seconds: 200)),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.cellScan.value,
      parse.cellScanResponse,
    );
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
        HttpError.fromJson(response.statusCode ?? 1000, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 1000,
      json,
      Cmd.sendAtCommand.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.atCommandResponse(json));
  }

  Future<HttpResponse<CardType?>> getCardType() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.changeCardType.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.changeCardType.value,
      parse.cardTypeResponse,
    );
  }

  Future<HttpResponse<CommandResult?>> setCardType({
    required String value,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.changeCardType.value,
          method: 'POST',
          extra: <String, dynamic>{'current_card_type': value},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        HttpError.fromJson(response.statusCode ?? 1000, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 1000,
      json,
      Cmd.changeCardType.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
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
        HttpError.fromJson(response.statusCode ?? 1000, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 1000,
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
        HttpError.fromJson(response.statusCode ?? 1000, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 1000,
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
        HttpError.fromJson(response.statusCode ?? 1000, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 1000,
      json,
      Cmd.plmnScan.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.plmnScanResponse(json));
  }

  Future<HttpResponse<PlmnLock?>> getPlmnLock() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.plmnLock.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.plmnLock.value,
      parse.plmnLockResponse,
    );
  }

  Future<HttpError?> setPlmnLock({required PlmnLock data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.plmnLock.value,
          method: 'POST',
          extra: data.toJson(),
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.plmnLock.value,
    );
  }

  Future<HttpResponse<SimStatus?>> getSimStatus() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.simStatus.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.simStatus.value,
      parse.simStatusResponse,
    );
  }

  Future<HttpError?> sendModemPin({required ModemPinRequest data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.sendModemPin.value,
          method: 'POST',
          extra: data.toJson(),
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.sendModemPin.value,
    );
  }

  Future<HttpResponse<UnlockSim?>> getUnlockSim() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.unlockSim.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.unlockSim.value,
      parse.unlockSimResponse,
    );
  }

  Future<HttpError?> unlockSim({required String code}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.unlockSim.value,
          method: 'POST',
          extra: <String, dynamic>{'unlock_nck_code': code},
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
