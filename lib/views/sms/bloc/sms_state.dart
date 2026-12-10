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
    required this.phoneBookMax,
    required this.phoneBookGroup,
    required this.receiveFull,
    required this.sendFull,
    required this.draftPhone,
    required this.draftMessage,
    this.errorMessage,
    this.successMessage,
  });
  const SmsState.initial()
    : loading = true,
      actionLoading = false,
      smsInfo = const SmsInfo(),
      ussdResult = null,
      inbox = const <SmsEntry>[],
      outbox = const <SmsEntry>[],
      smsSetting = const SmsSetting(),
      phoneBook = const <PhoneBookEntry>[],
      phoneBookTotal = 0,
      phoneBookMax = 0,
      phoneBookGroup = null,
      receiveFull = false,
      sendFull = false,
      draftPhone = '',
      draftMessage = '',
      errorMessage = null,
      successMessage = null;

  final bool loading;
  final bool actionLoading;
  final SmsInfo smsInfo;
  final UssdResult? ussdResult;
  final List<SmsEntry> inbox;
  final List<SmsEntry> outbox;
  final SmsSetting smsSetting;
  final List<PhoneBookEntry> phoneBook;
  final int phoneBookTotal;
  final int phoneBookMax;
  final String? phoneBookGroup;
  final bool receiveFull;
  final bool sendFull;
  final String draftPhone;
  final String draftMessage;
  final String? errorMessage;
  final String? successMessage;

  SmsState copyWith({
    bool? loading,
    bool? actionLoading,
    SmsInfo? smsInfo,
    UssdResult? ussdResult,
    List<SmsEntry>? inbox,
    List<SmsEntry>? outbox,
    SmsSetting? smsSetting,
    List<PhoneBookEntry>? phoneBook,
    int? phoneBookTotal,
    int? phoneBookMax,
    String? phoneBookGroup,
    bool? receiveFull,
    bool? sendFull,
    String? draftPhone,
    String? draftMessage,
    String? errorMessage,
    String? successMessage,
    bool clearError = false,
    bool clearMessage = false,
    bool clearUssdResult = false,
  }) {
    return SmsState(
      loading: loading ?? this.loading,
      actionLoading: actionLoading ?? this.actionLoading,
      smsInfo: smsInfo ?? this.smsInfo,
      ussdResult: clearUssdResult ? null : (ussdResult ?? this.ussdResult),
      inbox: inbox ?? this.inbox,
      outbox: outbox ?? this.outbox,
      smsSetting: smsSetting ?? this.smsSetting,
      phoneBook: phoneBook ?? this.phoneBook,
      phoneBookTotal: phoneBookTotal ?? this.phoneBookTotal,
      phoneBookMax: phoneBookMax ?? this.phoneBookMax,
      phoneBookGroup: phoneBookGroup ?? this.phoneBookGroup,
      receiveFull: receiveFull ?? this.receiveFull,
      sendFull: sendFull ?? this.sendFull,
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
      phoneBookMax,
      phoneBookGroup,
      receiveFull,
      sendFull,
      draftPhone,
      draftMessage,
      errorMessage ?? '',
      successMessage ?? '',
    ];
  }
}
