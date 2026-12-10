class PhoneBookEntry {
  const PhoneBookEntry({
    this.id,
    this.name,
    this.mobilNumber,
    this.homeNumber,
    this.officeNumber,
    this.email,
    this.group,
    this.location,
  });

  final String? id;
  final String? name;
  final String? mobilNumber;
  final String? homeNumber;
  final String? officeNumber;
  final String? email;
  final String? group;
  final String? location;

  factory PhoneBookEntry.fromJson(Map<String, dynamic> json) {
    return PhoneBookEntry(
      id: json['Id']?.toString(),
      name: json['name']?.toString(),
      mobilNumber: json['mobilNumber']?.toString(),
      homeNumber: json['homeNumber']?.toString(),
      officeNumber: json['officeNumber']?.toString(),
      email: json['email']?.toString(),
      group: json['group']?.toString(),
      location: json['location']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (id != null) {
      result['Id'] = id;
    }
    if (name != null) {
      result['name'] = name;
    }
    if (mobilNumber != null) {
      result['mobilNumber'] = mobilNumber;
    }
    if (homeNumber != null) {
      result['homeNumber'] = homeNumber;
    }
    if (officeNumber != null) {
      result['officeNumber'] = officeNumber;
    }
    if (email != null) {
      result['email'] = email;
    }
    if (group != null) {
      result['group'] = group;
    }
    if (location != null) {
      result['location'] = location;
    }
    return result;
  }

  PhoneBookEntry copyWith({
    String? id,
    String? name,
    String? mobilNumber,
    String? homeNumber,
    String? officeNumber,
    String? email,
    String? group,
    String? location,
  }) {
    return PhoneBookEntry(
      id: id ?? this.id,
      name: name ?? this.name,
      mobilNumber: mobilNumber ?? this.mobilNumber,
      homeNumber: homeNumber ?? this.homeNumber,
      officeNumber: officeNumber ?? this.officeNumber,
      email: email ?? this.email,
      group: group ?? this.group,
      location: location ?? this.location,
    );
  }
}

class PhoneBook {
  const PhoneBook({
    this.total = 0,
    this.max = 0,
    this.datas = const <PhoneBookEntry>[],
  });

  final int total;
  final int max;
  final List<PhoneBookEntry> datas;

  factory PhoneBook.fromJson(Map<String, dynamic> json) {
    final entries = <PhoneBookEntry>[];
    final raw = json['data'];
    if (raw is List) {
      for (final item in raw) {
        if (item is Map) {
          entries.add(PhoneBookEntry.fromJson(Map<String, dynamic>.from(item)));
        }
      }
    }
    return PhoneBook(
      total:
          int.tryParse(json['dev_used_record_number']?.toString() ?? '') ?? 0,
      max: int.tryParse(json['dev_max_record_number']?.toString() ?? '') ?? 0,
      datas: entries,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'dev_used_record_number': total.toString(),
      'dev_max_record_number': max.toString(),
      'data': datas.map((entry) {
        return entry.toJson();
      }).toList(),
    };
  }

  PhoneBook copyWith({int? total, int? max, List<PhoneBookEntry>? datas}) {
    return PhoneBook(
      total: total ?? this.total,
      max: max ?? this.max,
      datas: datas ?? this.datas,
    );
  }
}
