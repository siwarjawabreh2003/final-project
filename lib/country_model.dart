class Country {
  final String name;
  final String capital;
  final String region;
  final int population;
  final double area;
  final String flagUrl;
  final String currencies;
  final String languages;

  Country({
    required this.name,
    required this.capital,
    required this.region,
    required this.population,
    required this.area,
    required this.flagUrl,
    required this.currencies,
    required this.languages,
  });

  factory Country.fromJson(Map<String, dynamic> json) {
    String currenciesText = '';
    if (json['currencies'] != null && json['currencies'] is List) {
      List currenciesList = json['currencies'];
      if (currenciesList.isNotEmpty) {
        List<String> names = [];
        for (var currency in currenciesList) {
          if (currency['name'] != null) {
            names.add(currency['name']);
          }
        }
        currenciesText = names.join(', ');
      }
    }
    if (currenciesText.isEmpty) currenciesText = 'No currency';

   
    String languagesText = '';
    if (json['languages'] != null && json['languages'] is List) {
      List languagesList = json['languages'];
      if (languagesList.isNotEmpty) {
        List<String> names = [];
        for (var lang in languagesList) {
          if (lang['name'] != null) {
            names.add(lang['name']);
          }
        }
        languagesText = names.join(', ');
      }
    }
    if (languagesText.isEmpty) languagesText = 'No language';

    return Country(
      name: json['name'] ?? 'Unknown',
      capital: json['capital'] ?? 'No capital',
      region: json['region'] ?? 'Unknown',
      population: json['population'] ?? 0,
      area: (json['area'] ?? 0).toDouble(),
      flagUrl: _getFlagUrl(json),
      currencies: currenciesText,
      languages: languagesText,
    );
  }

  static String _getFlagUrl(Map<String, dynamic> json) {
    if (json['flags'] != null && json['flags'] is Map) {
      return json['flags']['png'] ?? '';
    }
    return json['flag'] ?? '';
  }
}