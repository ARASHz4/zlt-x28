import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/http/advance_api.dart';
import 'package:zlt_x28/http/models/http_error.dart';
import 'package:zlt_x28/models/display_solution.dart';
import 'package:zlt_x28/models/ue_config.dart';
import 'package:zlt_x28/models/rsrp_threshold.dart';
import 'package:zlt_x28/models/warm_control.dart';
import 'package:zlt_x28/models/sleep_settings.dart';
import 'package:zlt_x28/models/snmp.dart';
import 'package:zlt_x28/models/tr069.dart';
import 'package:zlt_x28/models/tr369.dart';
import 'package:zlt_x28/models/portal.dart';
import 'package:zlt_x28/models/one_net.dart';
import 'package:zlt_x28/models/dm_platform.dart';
import 'package:zlt_x28/models/telecom_dm.dart';
import 'package:zlt_x28/models/link_dm.dart';
import 'package:zlt_x28/models/mqtt.dart';
import 'package:zlt_x28/models/ip_passthrough.dart';
import 'package:zlt_x28/models/multi_ip_passthrough.dart';
import 'package:zlt_x28/models/ddns.dart';
import 'package:zlt_x28/models/sip_alg.dart';
import 'package:zlt_x28/models/pci_lock.dart';
import 'package:zlt_x28/models/vpn_generic.dart';
import 'package:zlt_x28/models/l2tpv3.dart';
import 'package:zlt_x28/models/gre.dart';
import 'package:zlt_x28/models/ipsec.dart';
import 'package:zlt_x28/models/vxlan.dart';
import 'package:zlt_x28/models/voice_advance.dart';
import 'package:zlt_x28/models/voice_basic.dart';
import 'package:zlt_x28/models/voip_advance.dart';
import 'package:zlt_x28/models/antenna_status.dart';
import 'package:zlt_x28/models/ipsec_status.dart';
import 'package:zlt_x28/models/pci_scan.dart';
import 'package:zlt_x28/models/slice_config.dart';
import 'package:zlt_x28/models/esim_info.dart';
import 'package:zlt_x28/models/mesh_setting.dart';
import 'package:zlt_x28/models/vpn_only_one.dart';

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
    on<PciLockModeApplied>(_onPciLockModeApplied);
    on<AntennaDirectionApplied>(_onAntennaDirectionApplied);
    on<SliceApplied>(_onSliceApplied);
    on<MeshApplied>(_onMeshApplied);
    on<EsimResetRequested>(_onEsimReset);
    on<EsimDownloadRequested>(_onEsimDownload);
    on<EsimUrlApplied>(_onEsimUrlApplied);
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
    final sliceRes = await _advanceApi.getSliceConfig();
    final esimInfoRes = await _advanceApi.getEsimInfo();
    final esimUrlRes = await _advanceApi.getEsimUrlSetting();
    final meshRes = await _advanceApi.getMeshSetting();
    final vpnOnlyRes = await _advanceApi.getVpnOnlyOne();
    final l2tpStatusRes = await _advanceApi.getL2tpv3Status();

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
    } else if (sliceRes.isFailure) {
      err = sliceRes.error?.displayMessage();
    } else if (esimInfoRes.isFailure) {
      err = esimInfoRes.error?.displayMessage();
    } else if (esimUrlRes.isFailure) {
      err = esimUrlRes.error?.displayMessage();
    } else if (meshRes.isFailure) {
      err = meshRes.error?.displayMessage();
    } else if (vpnOnlyRes.isFailure) {
      err = vpnOnlyRes.error?.displayMessage();
    } else if (l2tpStatusRes.isFailure) {
      err = l2tpStatusRes.error?.displayMessage();
    }
    emit(
      state.copyWith(
        loading: false,
        displaySolution: displaySolutionRes.data ?? const DisplaySolution(),
        ueConfig: ueConfigRes.data ?? const UeConfig(),
        rsrpThreshold: rsrpThresholdRes.data ?? const RsrpThreshold(),
        warmControl: warmControlRes.data ?? const WarmControl(),
        sleep: sleepRes.data ?? const SleepSettings(),
        snmp: snmpRes.data ?? const Snmp(),
        tr069: tr069Res.data ?? const Tr069(),
        tr369: tr369Res.data ?? const Tr369(),
        portal: portalRes.data ?? const Portal(),
        oneNet: oneNetRes.data ?? const OneNet(),
        dmPlatform: dmPlatformRes.data ?? const DmPlatform(),
        telecomDm: telecomDmRes.data ?? const TelecomDm(),
        linkDm: linkDmRes.data ?? const LinkDm(),
        mqtt: mqttRes.data ?? const MqttSettings(),
        ipPassthrough: ipPassthroughRes.data ?? const IpPassthrough(),
        multiIpPassthrough:
            multiIpPassthroughRes.data ?? const MultiIpPassthrough(),
        ddns: ddnsRes.data ?? const Ddns(),
        sipAlg: sipAlgRes.data ?? const SipAlg(),
        pciLock: pciLockRes.data ?? const PciLock(),
        vpnGeneric: vpnGenericRes.data ?? const VpnGeneric(),
        l2tpv3: l2tpv3Res.data ?? const L2tpv3(),
        gre: greRes.data ?? const Gre(),
        ipsec: ipsecRes.data ?? const Ipsec(),
        vxlan: vxlanRes.data ?? const Vxlan(),
        voiceAdvance: voiceAdvanceRes.data ?? const VoiceAdvance(),
        voiceBasic: voiceBasicRes.data ?? const VoiceBasic(),
        voipAdvance: voipAdvanceRes.data ?? const VoipAdvance(),
        antenna: antennaRes.data ?? const AntennaStatus(),
        ipsecStatus:
            ipsecStatusRes.data ?? const IpsecStatus(<String, dynamic>{}),
        sliceConfig: sliceRes.data ?? const SliceConfig(),
        esimInfo: esimInfoRes.data ?? const EsimInfo(),
        esimUrlSetting: esimUrlRes.data ?? const EsimUrlSetting(),
        meshSetting: meshRes.data ?? const MeshSetting(),
        vpnOnlyOne: vpnOnlyRes.data ?? const VpnOnlyOne(),
        l2tpv3Status: l2tpStatusRes.data?.status ?? '',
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
    final res = await _advanceApi.setDisplaySolution(value: event.value);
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
      enabled: event.enabled,
      value: event.value,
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
    final res = await _advanceApi.setSleepSettings(sleepTime: event.sleepTime);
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
    final res = await _advanceApi.setOneNet(enabled: event.enabled);
    await _finish(emit, res);
  }

  Future<void> _onDmApplied(DmApplied event, Emitter<AdvanceState> emit) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.setDmPlatform(enabled: event.enabled);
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

  bool _vpnBlocked(String kind, bool enabling) {
    if (!enabling) {
      return false;
    }
    final only = state.vpnOnlyOne;
    bool on(String? value) {
      return value?.trim() == '1';
    }

    if (kind == 'generic') {
      return on(only.greSwitch) ||
          on(only.l2tpv3Switch) ||
          on(only.vxlanSwitch) ||
          on(only.ipsecSwitch);
    }
    if (kind == 'gre') {
      return on(only.vpnSwitch) ||
          on(only.l2tpv3Switch) ||
          on(only.vxlanSwitch) ||
          on(only.ipsecSwitch);
    }
    if (kind == 'l2tpv3') {
      return on(only.vpnSwitch) ||
          on(only.greSwitch) ||
          on(only.vxlanSwitch) ||
          on(only.ipsecSwitch);
    }
    if (kind == 'vxlan') {
      return on(only.vpnSwitch) ||
          on(only.greSwitch) ||
          on(only.l2tpv3Switch) ||
          on(only.ipsecSwitch);
    }
    if (kind == 'ipsec') {
      return on(only.greSwitch) ||
          on(only.vxlanSwitch) ||
          on(only.l2tpv3Switch) ||
          (on(only.vpnSwitch) &&
              (state.vpnGeneric.vpnMode?.trim() ?? '') == '1');
    }
    return false;
  }

  Future<void> _guardedFinish(Emitter<AdvanceState> emit, bool blocked) async {
    if (blocked) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: 'Another VPN tunnel is already active',
        ),
      );
    }
  }

  Future<void> _onVpnGenericApplied(
    VpnGenericApplied event,
    Emitter<AdvanceState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    if (_vpnBlocked('generic', event.data.vpnSwitch == true)) {
      await _guardedFinish(emit, true);
      return;
    }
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
    if (_vpnBlocked('l2tpv3', event.data.l2tpv3Switch?.trim() == '1')) {
      await _guardedFinish(emit, true);
      return;
    }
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
    if (_vpnBlocked('gre', event.data.greSwitch == true)) {
      await _guardedFinish(emit, true);
      return;
    }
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
    if (_vpnBlocked('ipsec', event.data.ipsecSwitch == true)) {
      await _guardedFinish(emit, true);
      return;
    }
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
    if (_vpnBlocked('vxlan', event.data.vxlanSwitch == true)) {
      await _guardedFinish(emit, true);
      return;
    }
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

  Future<void> _onPciLockModeApplied(
    PciLockModeApplied event,
    Emitter<AdvanceState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.setPciLockMode(lockMode: event.lockMode);
    await _finish(emit, res);
  }

  Future<void> _onAntennaDirectionApplied(
    AntennaDirectionApplied event,
    Emitter<AdvanceState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.setAntennaDirection(
      direction: event.direction,
    );
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    final flag = res.data?.raw['flag']?.toString() ?? '';
    if (flag != '0') {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: 'Antenna change failed',
        ),
      );
      return;
    }
    await _finish(emit, null);
  }

  Future<void> _onSliceApplied(
    SliceApplied event,
    Emitter<AdvanceState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.setSliceConfig(data: event.data);
    await _finish(emit, res);
  }

  Future<void> _onMeshApplied(
    MeshApplied event,
    Emitter<AdvanceState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.setMeshSetting(data: event.data);
    await _finish(emit, res);
  }

  Future<void> _onEsimUrlApplied(
    EsimUrlApplied event,
    Emitter<AdvanceState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.setEsimUrlSetting(url: event.url);
    await _finish(emit, res);
  }

  Future<void> _onEsimReset(
    EsimResetRequested event,
    Emitter<AdvanceState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.resetEsimInfo();
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    final flag = res.data?.raw['flag']?.toString() ?? '';
    final code = res.data?.raw['isSuccess']?.toString() ?? '';
    if (flag != '1' || code != '0') {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: _esimResetError(code),
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        actionLoading: false,
        successMessage: 'esim_done',
        clearError: true,
      ),
    );
    add(const AdvanceRefreshed());
  }

  String _esimResetError(String code) {
    if (code == '-1') {
      return 'eSIM ICCID Error: 1200';
    }
    if (code == '-2') {
      return 'eSIM ICCID Error: 1201';
    }
    if (code == '-3' || code == '-4') {
      return 'eSIM ICCID Error: 120C';
    }
    if (code == '1') {
      return 'eSIM ICCID: ICCID OrAid Not Found';
    }
    if (code == '2') {
      return 'eSIM: Profile Not In Disabled State';
    }
    if (code == '3') {
      return 'eSIM ICCID: Disallowed By Policy';
    }
    if (code == '4') {
      return 'eSIM: Wrong Profile Reenabling';
    }
    if (code == '5') {
      return 'eSIM ICCID: Cat Busy';
    }
    if (code == '127') {
      return 'eSIM ICCID: Undefined Error';
    }
    return 'eSIM Error: Unknow';
  }

  Future<void> _onEsimDownload(
    EsimDownloadRequested event,
    Emitter<AdvanceState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.downloadEsimInfo();
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    final flag = res.data?.raw['flag']?.toString() ?? '';
    final code = res.data?.raw['isSuccess']?.toString() ?? '';
    if (flag != '1' || code != '0') {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: 'eSIM Download Error: $code',
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        actionLoading: false,
        successMessage: 'esim_done',
        clearError: true,
      ),
    );
    add(const AdvanceRefreshed());
  }

  Future<void> _onPciScan(
    PciScanRequested event,
    Emitter<AdvanceState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _advanceApi.scanPci(scanAll: event.scanAll);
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
        pciScan: res.data ?? const PciScan(),
        successMessage: 'pci_scanned',
        clearError: true,
      ),
    );
  }
}
