class DeviceInfo {
  const DeviceInfo({
    this.deviceTemperature,
    this.iduDevType,
    this.moduleImei,
    this.realFwversion,
    this.moduleHwversion,
    this.macAddress,
  });

  final String? deviceTemperature;
  final String? iduDevType;
  final String? moduleImei;
  final String? realFwversion;
  final String? moduleHwversion;
  final String? macAddress;

  factory DeviceInfo.fromJson(Map<String, dynamic> json) {
    return DeviceInfo(
      deviceTemperature: json['device_temperature']?.toString(),
      iduDevType: json['idu_dev_type']?.toString(),
      moduleImei: json['module_imei']?.toString(),
      realFwversion: json['real_fwversion']?.toString(),
      moduleHwversion: json['module_hwversion']?.toString(),
      macAddress: json['mac_address']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (deviceTemperature != null) {
      result['device_temperature'] = deviceTemperature;
    }
    if (iduDevType != null) {
      result['idu_dev_type'] = iduDevType;
    }
    if (moduleImei != null) {
      result['module_imei'] = moduleImei;
    }
    if (realFwversion != null) {
      result['real_fwversion'] = realFwversion;
    }
    if (moduleHwversion != null) {
      result['module_hwversion'] = moduleHwversion;
    }
    if (macAddress != null) {
      result['mac_address'] = macAddress;
    }
    return result;
  }
}
