import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/http/system_api.dart';
import 'package:zlt_x28/models/command_result.dart';

part 'advanced_event.dart';
part 'advanced_state.dart';

class AdvancedBloc extends Bloc<AdvancedEvent, AdvancedState> {
  AdvancedBloc({required this._systemApi})
    : super(const AdvancedState.initial()) {
    on<AdvancedCommandSent>(_onSend);
    on<AdvancedMethodChanged>(_onMethodChanged);
  }

  final SystemApi _systemApi;

  void _onMethodChanged(
    AdvancedMethodChanged event,
    Emitter<AdvancedState> emit,
  ) {
    emit(state.copyWith(method: event.method));
  }

  Future<void> _onSend(
    AdvancedCommandSent event,
    Emitter<AdvancedState> emit,
  ) async {
    emit(state.copyWith(loading: true, clearError: true, clearResult: true));
    final res = await _systemApi.sendCommand(
      cmd: event.cmd,
      method: state.method,
      extra: event.extra,
    );
    if (res.isFailure) {
      emit(
        state.copyWith(
          loading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
          result: CommandResult(
            raw: <String, dynamic>{
              'statusCode': res.error?.statusCode,
              'message': res.error?.message,
              'details': res.error?.details,
              'data': res.error?.data,
            },
          ),
        ),
      );
      return;
    }
    emit(state.copyWith(loading: false, result: res.data, clearError: true));
  }
}
