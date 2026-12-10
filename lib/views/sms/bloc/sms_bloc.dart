import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/http/sms_api.dart';
import 'package:zlt_x28/models/sms_list.dart';
import 'package:zlt_x28/models/sms_info.dart';
import 'package:zlt_x28/models/sms_setting.dart';
import 'package:zlt_x28/models/phone_book.dart';
import 'package:zlt_x28/models/ussd_result.dart';

part 'sms_event.dart';
part 'sms_state.dart';

class SmsBloc extends Bloc<SmsEvent, SmsState> {
  SmsBloc({required this._smsApi}) : super(const SmsState.initial()) {
    on<SmsStarted>(_onLoad);
    on<SmsRefreshed>(_onLoad);
    on<SmsSent>(_onSendSms);
    on<UssdSent>(_onSendUssd);
    on<UssdCancelRequested>(_onUssdCancel);
    on<SmsOpened>(_onOpened);
    on<SmsAllReadRequested>(_onAllRead);
    on<SmsDeleted>(_onDeleted);
    on<SmsMarkReadRequested>(_onMarkRead);
    on<SmsSettingApplied>(_onSmsSetting);
    on<PhoneBookSaved>(_onPhoneBookSaved);
    on<PhoneBookDeleted>(_onPhoneBookDeleted);
    on<PhoneBookGroupChanged>(_onPhoneBookGroup);
    on<PhoneBookAllDeleted>(_onPhoneBookAllDeleted);
    on<SmsDraftSet>(_onDraftSet);
  }

  final SmsApi _smsApi;

  Future<(List<SmsEntry>, String?, bool, bool)> _fetchAllSms(int subcmd) async {
    final all = <SmsEntry>[];
    var page = 1;
    String? failure;
    var receiveFull = false;
    var sendFull = false;
    while (true) {
      final res = await _smsApi.getSmsList(pageNum: page, subcmd: subcmd);
      if (res.isFailure || res.data == null) {
        if (page == 1) {
          failure = res.error?.displayMessage() ?? 'Error';
        }
        break;
      }
      if (page == 1) {
        receiveFull = res.data!.receiveFull?.trim() == '1';
        sendFull = res.data!.sendFull?.trim() == '1';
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
    return (all, failure, receiveFull, sendFull);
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
    var info = const SmsInfo();
    if (res.isFailure) {
      errorMessage = res.error?.displayMessage() ?? 'Error';
    } else {
      info = res.data ?? const SmsInfo();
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
        smsSetting: settingRes.data ?? const SmsSetting(),
        phoneBook: phoneBook.$1,
        phoneBookTotal: phoneBook.$2,
        phoneBookMax: phoneBook.$4,
        receiveFull: inboxResult.$3,
        sendFull: outboxResult.$4,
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
      phone: event.number,
      message: event.message,
    );
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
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
      state.copyWith(
        actionLoading: true,
        clearError: true,
        clearMessage: true,
        clearUssdResult: true,
      ),
    );
    final res = await _smsApi.sendUssd(code: event.code);
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    final code = res.data?.message?.trim() ?? '';
    if (code != '0') {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: code == '507' ? 'USSD timeout' : 'USSD error',
        ),
      );
      return;
    }
    // The panel waits 3 seconds, then polls the result with a GET.
    await Future<void>.delayed(const Duration(seconds: 3));
    final result = await _smsApi.getUssdResult();
    if (result.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: result.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    final ussd = result.data;
    if (ussd == null || ussd.code == '506' || ussd.code == '507') {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: ussd?.code == '507' ? 'USSD timeout' : 'USSD error',
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        actionLoading: false,
        successMessage: 'ussd_result',
        ussdResult: ussd,
        clearError: true,
      ),
    );
  }

  Future<void> _onUssdCancel(
    UssdCancelRequested event,
    Emitter<SmsState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _smsApi.cancelUssd();
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    final code = res.data?.message?.trim() ?? '';
    if (code != '0') {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: code == '507' ? 'USSD timeout' : 'USSD error',
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        actionLoading: false,
        successMessage: 'ussd_cancelled',
        clearUssdResult: true,
        clearError: true,
      ),
    );
  }

  Future<void> _onMarkRead(
    SmsMarkReadRequested event,
    Emitter<SmsState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _smsApi.markSmsRead(index: event.index);
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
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
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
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
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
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
    final res = await _smsApi.deleteSms(
      index: event.index,
      subcmd: event.subcmd,
    );
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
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

  Future<(List<PhoneBookEntry>, int, String?, int)> _fetchPhoneBook({
    String? group,
  }) async {
    final all = <PhoneBookEntry>[];
    var page = 1;
    var total = 0;
    var max = 0;
    String? failure;
    while (true) {
      final res = await _smsApi.getPhoneBook(pageNum: page, group: group);
      if (res.isFailure || res.data == null) {
        if (page == 1) {
          failure = res.error?.displayMessage() ?? 'Error';
        }
        break;
      }
      final book = res.data!;
      total = book.total;
      max = book.max;
      if (book.datas.isEmpty) {
        break;
      }
      all.addAll(book.datas);
      if (total > 0 && all.length >= total) {
        break;
      }
      if (page >= 30) {
        break;
      }
      page++;
    }
    return (all, total, failure, max);
  }

  Future<void> _onSmsSetting(
    SmsSettingApplied event,
    Emitter<SmsState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _smsApi.setSmsSetting(data: event.data);
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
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
    final res = await _smsApi.setPhoneBook(
      subcmd: event.subcmd,
      data: event.data,
    );
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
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
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
        ),
      );
      return;
    }
    emit(
      state.copyWith(actionLoading: false, successMessage: 'phonebook_deleted'),
    );
    add(const SmsRefreshed());
  }

  Future<void> _onPhoneBookGroup(
    PhoneBookGroupChanged event,
    Emitter<SmsState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final book = await _fetchPhoneBook(group: event.group);
    emit(
      state.copyWith(
        actionLoading: false,
        phoneBook: book.$1,
        phoneBookTotal: book.$2,
        phoneBookMax: book.$4,
        phoneBookGroup: event.group,
        errorMessage: book.$3,
        clearError: book.$3 == null,
      ),
    );
  }

  Future<void> _onPhoneBookAllDeleted(
    PhoneBookAllDeleted event,
    Emitter<SmsState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _smsApi.deletePhoneBookAll(group: event.group);
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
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
