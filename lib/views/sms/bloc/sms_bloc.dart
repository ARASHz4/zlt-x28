import 'dart:convert';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/http/sms_api.dart';
import 'package:zlt_x28/models/sms_list_response.dart';

part 'sms_event.dart';
part 'sms_state.dart';

class SmsBloc extends Bloc<SmsEvent, SmsState> {
  SmsBloc({required this._smsApi}) : super(const SmsState.initial()) {
    on<SmsStarted>(_onLoad);
    on<SmsRefreshed>(_onLoad);
    on<SmsSent>(_onSendSms);
    on<UssdSent>(_onSendUssd);
    on<SmsOpened>(_onOpened);
    on<SmsAllReadRequested>(_onAllRead);
    on<SmsDeleted>(_onDeleted);
    on<SmsSettingApplied>(_onSmsSetting);
    on<PhoneBookSaved>(_onPhoneBookSaved);
    on<PhoneBookDeleted>(_onPhoneBookDeleted);
    on<SmsDraftSet>(_onDraftSet);
  }

  final SmsApi _smsApi;

  Future<(List<SmsEntry>, String?)> _fetchAllSms(int subcmd) async {
    final all = <SmsEntry>[];
    var page = 1;
    String? failure;
    while (true) {
      final res = await _smsApi.getSmsList(pageNum: page, subcmd: subcmd);
      if (res.isFailure || res.data == null) {
        if (page == 1) {
          failure = res.error?.displayMessage() ?? 'Error';
        }
        break;
      }
      final entries = res.data!.entries;
      if (entries.isEmpty) {
        break;
      }
      all.addAll(entries);
      final total = res.data!.smsTotal;
      if (total > 0 && all.length >= total) {
        break;
      }
      if (page >= 20) {
        break;
      }
      page++;
    }
    return (all, failure);
  }

  Future<void> _onLoad(SmsEvent event, Emitter<SmsState> emit) async {
    emit(state.copyWith(loading: true, clearError: true, clearMessage: true));
    final res = await _smsApi.getSmsInfo();
    final inboxResult = await _fetchAllSms(0);
    final inbox = inboxResult.$1;
    final outboxResult = await _fetchAllSms(1);
    final outbox = outboxResult.$1;
    final settingRes = await _smsApi.getSmsSetting();
    final phoneBook = await _fetchPhoneBook();

    String? errorMessage;
    Map<String, dynamic> info = const <String, dynamic>{};
    if (res.isFailure) {
      errorMessage = res.error?.displayMessage() ?? 'Error';
    } else {
      info = res.data!.toJson();
    }
    errorMessage ??= inboxResult.$2;
    errorMessage ??= outboxResult.$2;
    errorMessage ??= phoneBook.$3;

    emit(
      state.copyWith(
        loading: false,
        smsInfo: info,
        inbox: inbox,
        outbox: outbox,
        smsSetting: settingRes.data?.toJson() ?? const <String, dynamic>{},
        phoneBook: phoneBook.$1,
        phoneBookTotal: phoneBook.$2,
        errorMessage: errorMessage,
        clearError: errorMessage == null,
      ),
    );
  }

  Future<void> _onSendSms(SmsSent event, Emitter<SmsState> emit) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _smsApi.sendSms(
      data: <String, dynamic>{
        'phoneNo': event.number,
        'content': base64Encode(utf8.encode(event.message)),
      },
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
    emit(
      state.copyWith(
        actionLoading: false,
        successMessage: 'sms_sent',
        clearError: true,
      ),
    );
    add(const SmsRefreshed());
  }

  Future<void> _onSendUssd(UssdSent event, Emitter<SmsState> emit) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _smsApi.sendUssd(
      data: <String, dynamic>{'ussdCode': event.code},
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
    emit(
      state.copyWith(
        actionLoading: false,
        successMessage: 'ussd_sent',
        ussdResult: res.data!.toJson(),
        clearError: true,
      ),
    );
  }

  Future<void> _onOpened(SmsOpened event, Emitter<SmsState> emit) async {
    SmsEntry? entry;
    for (final item in state.inbox) {
      if (item.index == event.index) {
        entry = item;
      }
    }
    if (entry == null || !entry.isUnread) {
      return;
    }
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _smsApi.markSmsRead(index: event.index);
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(state.copyWith(actionLoading: false, clearError: true));
    add(const SmsRefreshed());
  }

  Future<void> _onAllRead(
    SmsAllReadRequested event,
    Emitter<SmsState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _smsApi.markSmsRead(index: 'READ ALL');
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
        successMessage: 'sms_read_all',
        clearError: true,
      ),
    );
    add(const SmsRefreshed());
  }

  Future<void> _onDeleted(SmsDeleted event, Emitter<SmsState> emit) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _smsApi.deleteSms(index: event.index);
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
        successMessage: 'sms_deleted',
        clearError: true,
      ),
    );
    add(const SmsRefreshed());
  }

  Future<(List<dynamic>, int, String?)> _fetchPhoneBook() async {
    final all = <dynamic>[];
    var page = 1;
    var total = 0;
    String? failure;
    while (true) {
      final res = await _smsApi.getPhoneBook(pageNum: page, perPage: 10);
      if (res.isFailure || res.data == null) {
        if (page == 1) {
          failure = res.error?.displayMessage() ?? 'Error';
        }
        break;
      }
      final raw = res.data!.toJson();
      total =
          int.tryParse(raw['dev_used_record_number']?.toString() ?? '') ??
          total;
      final data = raw['data'];
      if (data is! List || data.isEmpty) {
        break;
      }
      all.addAll(data);
      if (total > 0 && all.length >= total) {
        break;
      }
      if (page >= 20) {
        break;
      }
      page++;
    }
    return (all, total, failure);
  }

  Future<void> _onSmsSetting(
    SmsSettingApplied event,
    Emitter<SmsState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _smsApi.setSmsSetting(data: event.data);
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
        successMessage: 'sms_setting_updated',
      ),
    );
    add(const SmsRefreshed());
  }

  Future<void> _onPhoneBookSaved(
    PhoneBookSaved event,
    Emitter<SmsState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final data = <String, dynamic>{...event.data, 'subcmd': event.subcmd};
    final res = await _smsApi.setPhoneBook(data: data);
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
      state.copyWith(actionLoading: false, successMessage: 'phonebook_saved'),
    );
    add(const SmsRefreshed());
  }

  Future<void> _onPhoneBookDeleted(
    PhoneBookDeleted event,
    Emitter<SmsState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _smsApi.deletePhoneBook(delId: event.delId);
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
      state.copyWith(actionLoading: false, successMessage: 'phonebook_deleted'),
    );
    add(const SmsRefreshed());
  }

  void _onDraftSet(SmsDraftSet event, Emitter<SmsState> emit) {
    emit(state.copyWith(draftPhone: event.phone, draftMessage: event.message));
  }
}
