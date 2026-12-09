part of 'sms_bloc.dart';

class SmsState extends Equatable {
  const SmsState({
    required this.loading,
    required this.actionLoading,
    required this.smsInfo,
    required this.ussdResult,
    required this.inbox,
    required this.outbox,
    required this.smsSetting,
    required this.phoneBook,
    required this.phoneBookTotal,
    required this.draftPhone,
    required this.draftMessage,
    this.errorMessage,
    this.successMessage,
  });
  const SmsState.initial()
    : loading = true,
      actionLoading = false,
      smsInfo = const <String, dynamic>{},
      ussdResult = const <String, dynamic>{},
      inbox = const <SmsEntry>[],
      outbox = const <SmsEntry>[],
      smsSetting = const <String, dynamic>{},
      phoneBook = const <dynamic>[],
      phoneBookTotal = 0,
      draftPhone = '',
      draftMessage = '',
      errorMessage = null,
      successMessage = null;

  final bool loading;
  final bool actionLoading;
  final Map<String, dynamic> smsInfo;
  final Map<String, dynamic> ussdResult;
  final List<SmsEntry> inbox;
  final List<SmsEntry> outbox;
  final Map<String, dynamic> smsSetting;
  final List<dynamic> phoneBook;
  final int phoneBookTotal;
  final String draftPhone;
  final String draftMessage;
  final String? errorMessage;
  final String? successMessage;

  SmsState copyWith({
    bool? loading,
    bool? actionLoading,
    Map<String, dynamic>? smsInfo,
    Map<String, dynamic>? ussdResult,
    List<SmsEntry>? inbox,
    List<SmsEntry>? outbox,
    Map<String, dynamic>? smsSetting,
    List<dynamic>? phoneBook,
    int? phoneBookTotal,
    String? draftPhone,
    String? draftMessage,
    String? errorMessage,
    String? successMessage,
    bool clearError = false,
    bool clearMessage = false,
  }) {
    return SmsState(
      loading: loading ?? this.loading,
      actionLoading: actionLoading ?? this.actionLoading,
      smsInfo: smsInfo ?? this.smsInfo,
      ussdResult: ussdResult ?? this.ussdResult,
      inbox: inbox ?? this.inbox,
      outbox: outbox ?? this.outbox,
      smsSetting: smsSetting ?? this.smsSetting,
      phoneBook: phoneBook ?? this.phoneBook,
      phoneBookTotal: phoneBookTotal ?? this.phoneBookTotal,
      draftPhone: draftPhone ?? this.draftPhone,
      draftMessage: draftMessage ?? this.draftMessage,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      successMessage: clearMessage
          ? null
          : (successMessage ?? this.successMessage),
    );
  }

  @override
  List<Object?> get props {
    return <Object?>[
      loading,
      actionLoading,
      smsInfo,
      ussdResult,
      inbox,
      outbox,
      smsSetting,
      phoneBook,
      phoneBookTotal,
      draftPhone,
      draftMessage,
      errorMessage ?? '',
      successMessage ?? '',
    ];
  }
}
