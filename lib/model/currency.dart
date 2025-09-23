import 'dart:convert';

class Currency {
  final String code;
  final String name;

  Currency({required this.code, required this.name});

  Currency copyWith({String? code, String? name}) {
    return Currency(code: code ?? this.code, name: name ?? this.name);
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'code': code, 'name': name};
  }

  factory Currency.fromMap(Map<String, dynamic> map) {
    return Currency(code: map['code'] as String, name: map['name'] as String);
  }

  factory Currency.fromJson(String source) =>
      Currency.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'Currency(code: $code, name: $name)';
}
