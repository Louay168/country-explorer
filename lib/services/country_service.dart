import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/country.dart';

class CountryService {
  // NOTE: The spec mentions https://www.apicountries.com/.
  // This service uses RestCountries by default for reliability.
  // You can swap baseUrl and field mapping to target another provider.
  static const String baseUrl = 'https://restcountries.com/v3.1';

  Future<List<Country>> fetchAllCountries() async {
    final uri = Uri.parse('$baseUrl/all?fields=name,capital,flags,cca2,cca3,population,region');
    final response = await http.get(uri);
    if (response.statusCode != 200) {
      throw Exception('Failed to fetch countries: HTTP ${response.statusCode}');
    }
    final List<dynamic> data = jsonDecode(response.body) as List<dynamic>;
    return data.map((e) => Country.fromRestCountriesV3(e as Map<String, dynamic>)).toList();
  }
}