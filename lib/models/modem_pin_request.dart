class ModemPinRequest {
  const ModemPinRequest({
    this.pin,
    this.pinPasswordChange,
    this.puk,
    this.enable,
    this.subcmd,
  });

  final String? pin;
  final String? pinPasswordChange;
  final String? puk;
  final String? enable;
  final String? subcmd;

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (pin != null) {
      result['pin'] = pin;
    }
    if (pinPasswordChange != null) {
      result['pinPasswordChange'] = pinPasswordChange;
    }
    if (puk != null) {
      result['puk'] = puk;
    }
    if (enable != null) {
      result['enable'] = enable;
    }
    if (subcmd != null) {
      result['subcmd'] = subcmd;
    }
    return result;
  }
}
