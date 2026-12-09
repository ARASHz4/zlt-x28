import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/http/advance_api.dart';
import 'package:zlt_x28/http/models/http_error.dart';

part 'advance_event.dart';
part 'advance_state.dart';

class AdvanceBloc extends Bloc<AdvanceEvent, AdvanceState> {
  AdvanceBloc({required this._advanceApi})
    : super(const AdvanceState.initial()) {
    on<AdvanceStarted>(_onLoad);
    on<AdvanceRefreshed>(_onLoad);
    on<DisplaySolutionApplied>(_onDisplaySolutionApplied);
    on<UeConfigApplied>(_onUeConfigApplied);
    on<RsrpApplied>(_onRsrpApplied);
    on<WarmControlApplied>(_onWarmControlApplied);
    on<SleepApplied>(_onSleepApplied);
    on<SnmpApplied>(_onSnmpApplied);
    on<Tr069Applied>(_onTr069Applied);
    on<Tr369Applied>(_onTr369Applied);
    on<PortalApplied>(_onPortalApplied);
    on<OneNetApplied>(_onOneNetApplied);
    on<DmApplied>(_onDmApplied);
    on<TelecomDmApplied>(_onTelecomDmApplied);
    on<LinkDmApplied>(_onLinkDmApplied);
    on<MqttApplied>(_onMqttApplied);
    on<IpPassthroughApplied>(_onIpPassthroughApplied);
    on<MultiIpPassthroughApplied>(_onMultiIpPassthroughApplied);
    on<DdnsApplied>(_onDdnsApplied);
    on<SipAlgApplied>(_onSipAlgApplied);
    on<PciLockApplied>(_onPciLockApplied);
    on<VpnGenericApplied>(_onVpnGenericApplied);
    on<L2tpv3Applied>(_onL2tpv3Applied);
    on<GreApplied>(_onGreApplied);
    on<IpsecApplied>(_onIpsecApplied);
    on<VxlanApplied>(_onVxlanApplied);
    on<VoiceAdvanceApplied>(_onVoiceAdvanceApplied);
    on<VoiceBasicApplied>(_onVoiceBasicApplied);
    on<VoipAdvanceApplied>(_onVoipAdvanceApplied);
    on<PciScanRequested>(_onPciScan);
  }

  final AdvanceApi _advanceApi;

  Future<void> _onLoad(AdvanceEvent event, Emitter<AdvanceState> emit) async {
    emit(state.copyWith(loading: true, clearError: true, clearMessage: true));
    final displaySolutionRes = await _advanceApi.getDisplaySolution();
    final ueConfigRes = await _advanceApi.getUeConfig();
    final rsrpThresholdRes = await _advanceApi.getRsrpThreshold();
    final warmControlRes = await _advanceApi.getWarmControl();
    final sleepRes = await _advanceApi.getSleepSettings();
    final snmpRes = await _advanceApi.getSnmp();
    final tr069Res = await _advanceApi.getTr069();
    final tr369Res = await _advanceApi.getTr369();
    final portalRes = await _advanceApi.getPortal();
    final oneNetRes = await _advanceApi.getOneNet();
    final dmPlatformRes = await _advanceApi.getDmPlatform();
    final telecomDmRes = await _advanceApi.getTelecomDm();
    final linkDmRes = await _advanceApi.getLinkDm();
    final mqttRes = await _advanceApi.getMqttSettings();
    final ipPassthroughRes = await _advanceApi.getIpPassthrough();
    final multiIpPassthroughRes = await _advanceApi.getMultiIpPassthrough();
    final ddnsRes = await _advanceApi.getDdns();
    final sipAlgRes = await _advanceApi.getSipAlg();
    final pciLockRes = await _advanceApi.getPciLock();
    final vpnGenericRes = await _advanceApi.getVpnGeneric();
    final l2tpv3Res = await _advanceApi.getL2tpv3();
    final greRes = await _advanceApi.getGre();
    final ipsecRes = await _advanceApi.getIpsec();
    final vxlanRes = await _advanceApi.getVxlan();
    final voiceAdvanceRes = await _advanceApi.getVoiceAdvance();
    final voiceBasicRes = await _advanceApi.getVoiceBasic();
    final voipAdvanceRes = await _advanceApi.getVoipAdvance();
    final antennaRes = await _advanceApi.getAntennaStatus();
    final ipsecStatusRes = await _advanceApi.getIpsecStatus();

    String? err;
    if (displaySolutionRes.isFailure) {
      err = displaySolutionRes.error?.displayMessage();
    } else if (ueConfigRes.isFailure) {
      err = ueConfigRes.error?.displayMessage();
    } else if (rsrpThresholdRes.isFailure) {
      err = rsrpThresholdRes.error?.displayMessage();
    } else if (warmControlRes.isFailure) {
      err = warmControlRes.error?.displayMessage();
    } else if (sleepRes.isFailure) {
      err = sleepRes.error?.displayMessage();
    } else if (snmpRes.isFailure) {
      err = snmpRes.error?.displayMessage();
    } else if (tr069Res.isFailure) {
      err = tr069Res.error?.displayMessage();
    } else if (tr369Res.isFailure) {
      err = tr369Res.error?.displayMessage();
    } else if (portalRes.isFailure) {
      err = portalRes.error?.displayMessage();
    } else if (oneNetRes.isFailure) {
      err = oneNetRes.error?.displayMessage();
    } else if (dmPlatformRes.isFailure) {
      err = dmPlatformRes.error?.displayMessage();
    } else if (telecomDmRes.isFailure) {
      err = telecomDmRes.error?.displayMessage();
    } else if (linkDmRes.isFailure) {
      err = linkDmRes.error?.displayMessage();
    } else if (mqttRes.isFailure) {
      err = mqttRes.error?.displayMessage();
    } else if (ipPassthroughRes.isFailure) {
      err = ipPassthroughRes.error?.displayMessage();
    } else if (multiIpPassthroughRes.isFailure) {
      err = multiIpPassthroughRes.error?.displayMessage();
    } else if (ddnsRes.isFailure) {
      err = ddnsRes.error?.displayMessage();
    } else if (sipAlgRes.isFailure) {
      err = sipAlgRes.error?.displayMessage();
    } else if (pciLockRes.isFailure) {
      err = pciLockRes.error?.displayMessage();
    } else if (vpnGenericRes.isFailure) {
      err = vpnGenericRes.error?.displayMessage();
    } else if (l2tpv3Res.isFailure) {
      err = l2tpv3Res.error?.displayMessage();
    } else if (greRes.isFailure) {
      err = greRes.error?.displayMessage();
    } else if (ipsecRes.isFailure) {
      err = ipsecRes.error?.displayMessage();
    } else if (vxlanRes.isFailure) {
      err = vxlanRes.error?.displayMessage();
    } else if (voiceAdvanceRes.isFailure) {
      err = voiceAdvanceRes.error?.displayMessage();
    } else if (voiceBasicRes.isFailure) {
      err = voiceBasicRes.error?.displayMessage();
    } else if (voipAdvanceRes.isFailure) {
      err = voipAdvanceRes.error?.displayMessage();
    } else if (antennaRes.isFailure) {
      err = antennaRes.error?.displayMessage();
    } else if (ipsecStatusRes.isFailure) {
      err = ipsecStatusRes.error?.displayMessage();
    }
    emit(
      state.copyWith(
        loading: false,
        displaySolution:
            displaySolutionRes.data?.toJson() ?? const <String, dynamic>{},
        ueConfig: ueConfigRes.data?.toJson() ?? const <String, dynamic>{},
        rsrpThreshold:
            rsrpThresholdRes.data?.toJson() ?? const <String, dynamic>{},
        warmControl: warmControlRes.data?.toJson() ?? const <String, dynamic>{},
        sleep: sleepRes.data?.toJson() ?? const <String, dynamic>{},
        snmp: snmpRes.data?.toJson() ?? const <String, dynamic>{},
        tr069: tr069Res.data?.toJson() ?? const <String, dynamic>{},
        tr369: tr369Res.data?.toJson() ?? const <String, dynamic>{},
        portal: portalRes.data?.toJson() ?? const <String, dynamic>{},
        oneNet: oneNetRes.data?.toJson() ?? const <String, dynamic>{},
        dmPlatform: dmPlatformRes.data?.toJson() ?? const <String, dynamic>{},
        telecomDm: telecomDmRes.data?.toJson() ?? const <String, dynamic>{},
        linkDm: linkDmRes.data?.toJson() ?? const <String, dynamic>{},
        mqtt: mqttRes.data?.toJson() ?? const <String, dynamic>{},
        ipPassthrough:
            ipPassthroughRes.data?.toJson() ?? const <String, dynamic>{},
        multiIpPassthrough:
            multiIpPassthroughRes.data?.toJson() ?? const <String, dynamic>{},
        ddns: ddnsRes.data?.toJson() ?? const <String, dynamic>{},
        sipAlg: sipAlgRes.data?.toJson() ?? const <String, dynamic>{},
        pciLock: pciLockRes.data?.toJson() ?? const <String, dynamic>{},
        vpnGeneric: vpnGenericRes.data?.toJson() ?? const <String, dynamic>{},
        l2tpv3: l2tpv3Res.data?.toJson() ?? const <String, dynamic>{},
        gre: greRes.data?.toJson() ?? const <String, dynamic>{},
        ipsec: ipsecRes.data?.toJson() ?? const <String, dynamic>{},
        vxlan: vxlanRes.data?.toJson() ?? const <String, dynamic>{},
        voiceAdvance:
            voiceAdvanceRes.data?.toJson() ?? const <String, dynamic>{},
        voiceBasic: voiceBasicRes.data?.toJson() ?? const <String, dynamic>{},
        voipAdvance: voipAdvanceRes.data?.toJson() ?? const <String, dynamic>{},
        antenna: antennaRes.data?.toJson() ?? const <String, dynamic>{},
        ipsecStatus: ipsecStatusRes.data?.toJson() ?? const <String, dynamic>{},
        errorMessage: err,
        clearError: err == null,
      ),
    );
  }

  Future<void> _finish(Emitter<AdvanceState> emit, HttpError? error) async {
    if (error != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: error.displayMessage(),
        ),
      );
      return;
    }
    emit(state.copyWith(actionLoading: false, successMessage: 'saved'));
    add(const AdvanceRefreshed());
  }

  Future<void> _onDisplaySolutionApplied(
    DisplaySolutionApplied event,
    Emitter<AdvanceState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.setDisplaySolution(
      data: <String, dynamic>{'value': event.value},
    );
    await _finish(emit, res);
  }

  Future<void> _onUeConfigApplied(
    UeConfigApplied event,
    Emitter<AdvanceState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.setUeConfig(data: event.data);
    await _finish(emit, res);
  }

  Future<void> _onRsrpApplied(
    RsrpApplied event,
    Emitter<AdvanceState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.setRsrpThreshold(
      data: <String, dynamic>{
        'rsrpThreshold': event.enabled ? event.value : '0',
      },
    );
    await _finish(emit, res);
  }

  Future<void> _onWarmControlApplied(
    WarmControlApplied event,
    Emitter<AdvanceState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.setWarmControl(data: event.data);
    await _finish(emit, res);
  }

  Future<void> _onSleepApplied(
    SleepApplied event,
    Emitter<AdvanceState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.setSleepSettings(
      data: <String, dynamic>{'sleepTime': event.sleepTime},
    );
    await _finish(emit, res);
  }

  Future<void> _onSnmpApplied(
    SnmpApplied event,
    Emitter<AdvanceState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.setSnmp(data: event.data);
    await _finish(emit, res);
  }

  Future<void> _onTr069Applied(
    Tr069Applied event,
    Emitter<AdvanceState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.setTr069(data: event.data);
    await _finish(emit, res);
  }

  Future<void> _onTr369Applied(
    Tr369Applied event,
    Emitter<AdvanceState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.setTr369(data: event.data);
    await _finish(emit, res);
  }

  Future<void> _onPortalApplied(
    PortalApplied event,
    Emitter<AdvanceState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.setPortal(data: event.data);
    await _finish(emit, res);
  }

  Future<void> _onOneNetApplied(
    OneNetApplied event,
    Emitter<AdvanceState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.setOneNet(
      data: <String, dynamic>{'onenet': event.enabled ? '1' : '0'},
    );
    await _finish(emit, res);
  }

  Future<void> _onDmApplied(DmApplied event, Emitter<AdvanceState> emit) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.setDmPlatform(
      data: <String, dynamic>{'dm': event.enabled ? '1' : '0'},
    );
    await _finish(emit, res);
  }

  Future<void> _onTelecomDmApplied(
    TelecomDmApplied event,
    Emitter<AdvanceState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.setTelecomDm(data: event.data);
    await _finish(emit, res);
  }

  Future<void> _onLinkDmApplied(
    LinkDmApplied event,
    Emitter<AdvanceState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.setLinkDm(data: event.data);
    await _finish(emit, res);
  }

  Future<void> _onMqttApplied(
    MqttApplied event,
    Emitter<AdvanceState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.setMqttSettings(data: event.data);
    await _finish(emit, res);
  }

  Future<void> _onIpPassthroughApplied(
    IpPassthroughApplied event,
    Emitter<AdvanceState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.setIpPassthrough(data: event.data);
    await _finish(emit, res);
  }

  Future<void> _onMultiIpPassthroughApplied(
    MultiIpPassthroughApplied event,
    Emitter<AdvanceState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.setMultiIpPassthrough(data: event.data);
    await _finish(emit, res);
  }

  Future<void> _onDdnsApplied(
    DdnsApplied event,
    Emitter<AdvanceState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.setDdns(data: event.data);
    await _finish(emit, res);
  }

  Future<void> _onSipAlgApplied(
    SipAlgApplied event,
    Emitter<AdvanceState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.setSipAlg(data: event.data);
    await _finish(emit, res);
  }

  Future<void> _onPciLockApplied(
    PciLockApplied event,
    Emitter<AdvanceState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.setPciLock(data: event.data);
    await _finish(emit, res);
  }

  Future<void> _onVpnGenericApplied(
    VpnGenericApplied event,
    Emitter<AdvanceState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.setVpnGeneric(data: event.data);
    await _finish(emit, res);
  }

  Future<void> _onL2tpv3Applied(
    L2tpv3Applied event,
    Emitter<AdvanceState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.setL2tpv3(data: event.data);
    await _finish(emit, res);
  }

  Future<void> _onGreApplied(
    GreApplied event,
    Emitter<AdvanceState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.setGre(data: event.data);
    await _finish(emit, res);
  }

  Future<void> _onIpsecApplied(
    IpsecApplied event,
    Emitter<AdvanceState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.setIpsec(data: event.data);
    await _finish(emit, res);
  }

  Future<void> _onVxlanApplied(
    VxlanApplied event,
    Emitter<AdvanceState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.setVxlan(data: event.data);
    await _finish(emit, res);
  }

  Future<void> _onVoiceAdvanceApplied(
    VoiceAdvanceApplied event,
    Emitter<AdvanceState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.setVoiceAdvance(data: event.data);
    await _finish(emit, res);
  }

  Future<void> _onVoiceBasicApplied(
    VoiceBasicApplied event,
    Emitter<AdvanceState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.setVoiceBasic(data: event.data);
    await _finish(emit, res);
  }

  Future<void> _onVoipAdvanceApplied(
    VoipAdvanceApplied event,
    Emitter<AdvanceState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.setVoipAdvance(data: event.data);
    await _finish(emit, res);
  }

  Future<void> _onPciScan(
    PciScanRequested event,
    Emitter<AdvanceState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.scanPci();
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        actionLoading: false,
        pciScan: res.data!.toJson(),
        successMessage: 'pci_scanned',
        clearError: true,
      ),
    );
  }
}
