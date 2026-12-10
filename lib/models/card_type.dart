class CardType {
  const CardType({this.currentCardType});

  final String? currentCardType;

  factory CardType.fromJson(Map<String, dynamic> json) {
    return CardType(currentCardType: json['current_card_type']?.toString());
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (currentCardType != null) {
      result['current_card_type'] = currentCardType;
    }
    return result;
  }

  CardType copyWith({String? currentCardType}) {
    return CardType(currentCardType: currentCardType ?? this.currentCardType);
  }
}
