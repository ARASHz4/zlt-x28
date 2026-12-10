class PlmnLock {
  const PlmnLock({this.lockPlmn, this.lockPlmnList});

  final String? lockPlmn;
  final String? lockPlmnList;

  factory PlmnLock.fromJson(Map<String, dynamic> json) {
    return PlmnLock(
      lockPlmn: json['lockPlmn']?.toString(),
      lockPlmnList: json['lockPlmnList']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (lockPlmn != null) {
      result['lockPlmn'] = lockPlmn;
    }
    if (lockPlmnList != null) {
      result['lockPlmnList'] = lockPlmnList;
    }
    return result;
  }

  PlmnLock copyWith({String? lockPlmn, String? lockPlmnList}) {
    return PlmnLock(
      lockPlmn: lockPlmn ?? this.lockPlmn,
      lockPlmnList: lockPlmnList ?? this.lockPlmnList,
    );
  }
}
