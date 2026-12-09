import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/http/sms_api.dart';

part 'sms_event.dart';
part 'sms_state.dart';

class SmsBloc extends Bloc<SmsEvent, SmsState> {
  SmsBloc({required this._smsApi})
      : super(const SmsState.initial()) {
    on<SmsStarted>(_onLoad);
    on<SmsRefreshed>(_onLoad);
    on<SmsSent>(_onSendSms);
    on<UssdSent>(_onSendUssd);
  }

  final SmsApi _smsApi;

  Future<void> _onLoad(SmsEvent event, Emitter<SmsState> emit) async {
    emit(state.copyWith(loading: true, clearError: true, clearMessage: true));
    final res = await _smsApi.getSmsInfo();
    if (res.isFailure) {
      emit(state.copyWith(loading: false, errorMessage: res.error?.displayMessage() ?? 'Error'));
      return;
    }
    emit(state.copyWith(loading: false, smsInfo: res.data!.toJson(), clearError: true));
  }

  Future<void> _onSendSms(SmsSent event, Emitter<SmsState> emit) async {
    emit(state.copyWith(actionLoading: true, clearError: true, clearMessage: true));
    final res = await _smsApi.sendSms(data: <String, dynamic>{'number': event.number, 'smsContent': event.message});
    if (res.isFailure) {
      emit(state.copyWith(actionLoading: false, errorMessage: res.error?.displayMessage() ?? 'Error'));
      return;
    }
    emit(state.copyWith(actionLoading: false, successMessage: 'sms_sent', clearError: true));
  }

  Future<void> _onSendUssd(UssdSent event, Emitter<SmsState> emit) async {
    emit(state.copyWith(actionLoading: true, clearError: true, clearMessage: true));
    final res = await _smsApi.sendUssd(data: <String, dynamic>{'ussdCode': event.code});
    if (res.isFailure) {
      emit(state.copyWith(actionLoading: false, errorMessage: res.error?.displayMessage() ?? 'Error'));
      return;
    }
    emit(state.copyWith(actionLoading: false, successMessage: 'ussd_sent', ussdResult: res.data!.toJson(), clearError: true));
  }
}
