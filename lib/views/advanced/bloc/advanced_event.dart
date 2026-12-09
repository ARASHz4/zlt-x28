part of 'advanced_bloc.dart';

abstract class AdvancedEvent extends Equatable {
  const AdvancedEvent();
  @override
  List<Object?> get props {
    return <Object?>[];
  }
}

class AdvancedMethodChanged extends AdvancedEvent {
  const AdvancedMethodChanged(this.method);
  final String method;
  @override
  List<Object?> get props {
    return <Object?>[method];
  }
}

class AdvancedCommandSent extends AdvancedEvent {
  const AdvancedCommandSent({required this.cmd, required this.extra});
  final int cmd;
  final Map<String, dynamic> extra;
  @override
  List<Object?> get props {
    return <Object?>[cmd, extra];
  }
}
