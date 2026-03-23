class Address {
  final String id;
  final String label;
  final String fullName;
  final String phone;
  final String line1;
  final String line2;
  final String city;
  final String state;
  final String postalCode;
  final String country;
  final bool isDefault;

  const Address({
    required this.id,
    required this.label,
    required this.fullName,
    required this.phone,
    required this.line1,
    this.line2 = '',
    required this.city,
    required this.state,
    required this.postalCode,
    required this.country,
    this.isDefault = false,
  });

  String get singleLine =>
      '$line1${line2.isNotEmpty ? ', $line2' : ''}, $city, $state $postalCode, $country';

  Address copyWith({
    String? label,
    String? fullName,
    String? phone,
    String? line1,
    String? line2,
    String? city,
    String? state,
    String? postalCode,
    String? country,
    bool? isDefault,
  }) =>
      Address(
        id: id,
        label: label ?? this.label,
        fullName: fullName ?? this.fullName,
        phone: phone ?? this.phone,
        line1: line1 ?? this.line1,
        line2: line2 ?? this.line2,
        city: city ?? this.city,
        state: state ?? this.state,
        postalCode: postalCode ?? this.postalCode,
        country: country ?? this.country,
        isDefault: isDefault ?? this.isDefault,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'label': label,
        'fullName': fullName,
        'phone': phone,
        'line1': line1,
        'line2': line2,
        'city': city,
        'state': state,
        'postalCode': postalCode,
        'country': country,
        'isDefault': isDefault,
      };

  factory Address.fromJson(Map<String, dynamic> j) => Address(
        id: j['id'].toString(),
        label: (j['label'] as String?) ?? 'Home',
        fullName: (j['fullName'] ?? j['full_name']) as String,
        phone: j['phone'] as String,
        line1: j['line1'] as String,
        line2: (j['line2'] as String?) ?? '',
        city: j['city'] as String,
        state: j['state'] as String,
        postalCode: (j['postalCode'] ?? j['postal_code']) as String,
        country: j['country'] as String,
        isDefault: ((j['isDefault'] ?? j['is_default']) as bool?) ?? false,
      );
}
