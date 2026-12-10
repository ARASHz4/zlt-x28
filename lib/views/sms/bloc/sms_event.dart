part of 'sms_bloc.dart';

abstract class SmsEvent extends Equatable {
  const SmsEvent();
  @override
  List<Object?> get props {
    return <Object?>[];
  }
}

class SmsStarted extends SmsEvent {
  const SmsStarted();
}

class SmsRefreshed extends SmsEvent {
  const SmsRefreshed();
}

class SmsSent extends SmsEvent {
  const SmsSent({required this.number, required this.message});
  final String number;
  final String message;
  @override
  List<Object?> get props {
    return <Object?>[number, message];
  }
}

class UssdSent extends SmsEvent {
  const UssdSent(this.code);
  final String code;
  @override
  List<Object?> get props {
    return <Object?>[code];
  }
}

class SmsOpened extends SmsEvent {
  const SmsOpened(this.index);
  final String index;
  @override
  List<Object?> get props {
    return <Object?>[index];
  }
}

class SmsDeleted extends SmsEvent {
  const SmsDeleted(this.index, {this.subcmd = 0});
  final String index;
  final int subcmd;
  @override
  List<Object?> get props {
    return <Object?>[index, subcmd];
  }
}

class SmsMarkReadRequested extends SmsEvent {
  const SmsMarkReadRequested(this.index);
  final String index;
  @override
  List<Object?> get props {
    return <Object?>[index];
  }
}

class UssdCancelRequested extends SmsEvent {
  const UssdCancelRequested();
}

class PhoneBookGroupChanged extends SmsEvent {
  const PhoneBookGroupChanged(this.group);
  final String? group;
  @override
  List<Object?> get props {
    return <Object?>[group];
  }
}

class PhoneBookAllDeleted extends SmsEvent {
  const PhoneBookAllDeleted({this.group});
  final String? group;
  @override
  List<Object?> get props {
    return <Object?>[group];
  }
}

class SmsAllReadRequested extends SmsEvent {
  const SmsAllReadRequested();
}

class SmsSettingApplied extends SmsEvent {
  const SmsSettingApplied(this.data);
  final SmsSetting data;
  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class PhoneBookSaved extends SmsEvent {
  const PhoneBookSaved({required this.subcmd, required this.data});
  final int subcmd;
  final PhoneBookEntry data;
  @override
  List<Object?> get props {
    return <Object?>[subcmd, data];
  }
}

class PhoneBookDeleted extends SmsEvent {
  const PhoneBookDeleted(this.delId);
  final String delId;
  @override
  List<Object?> get props {
    return <Object?>[delId];
  }
}

class SmsDraftSet extends SmsEvent {
  const SmsDraftSet({this.phone, this.message});

  final String? phone;
  final String? message;

  @override
  List<Object?> get props {
    return <Object?>[phone ?? '', message ?? ''];
  }
}
