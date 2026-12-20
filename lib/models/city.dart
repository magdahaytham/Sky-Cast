class City {
  const City({
    required this.id,
    required this.name,
    required this.country,
    required this.latitude,
    required this.longitude,
    this.region,
  });

  factory City.fromJson(Map<String, dynamic> json) => City(
        id: json['id'] as int,
        name: json['name'] as String,
        country: (json['country'] as String?) ?? '',
        region: json['admin1'] as String?,
        latitude: (json['latitude'] as num).toDouble(),
        longitude: (json['longitude'] as num).toDouble(),
      );

  static const cairo = City(
    id: 360630,
    name: 'Cairo',
    country: 'Egypt',
    region: 'Cairo',
    latitude: 30.06263,
    longitude: 31.24967,
  );

  final int id;
  final String name;
  final String country;
  final String? region;
  final double latitude;
  final double longitude;

  String get subtitle => [region, country]
      .where((part) => part != null && part.isNotEmpty)
      .join(', ');

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'country': country,
        'admin1': region,
        'latitude': latitude,
        'longitude': longitude,
      };

  @override
  bool operator ==(Object other) => other is City && other.id == id;

  @override
  int get hashCode => id.hashCode;
}
