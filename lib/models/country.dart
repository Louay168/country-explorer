class Country {
  final String code; // ISO cca2 or cca3
  final String name;
  final String capital;
  final String flagUrl;
  final int population;
  final String region;

  Country({
    required this.code,
    required this.name,
    required this.capital,
    required this.flagUrl,
    required this.population,
    required this.region,
  });

  factory Country.fromRestCountriesV3(Map<String, dynamic> json) {
    final nameObj = json['name'] as Map<String, dynamic>?;
    final flagsObj = json['flags'] as Map<String, dynamic>?;
    final capitals = json['capital'] as List<dynamic>?;
    final pop = json['population'] as int?;
    final region = json['region'] as String?;
    final code = (json['cca3'] as String?) ?? (json['cca2'] as String?) ?? '';
    return Country(
      code: code,
      name: (nameObj?['common'] as String?) ?? (nameObj?['official'] as String?) ?? 'Unknown',
      capital: (capitals != null && capitals.isNotEmpty) ? (capitals.first as String) : '—',
      flagUrl: (flagsObj?['png'] as String?) ?? (flagsObj?['svg'] as String?) ?? '',
      population: pop ?? 0,
      region: region ?? '—',
    );
  }
}