import 'package:http/http.dart' as http;
import 'dart:convert';
import 'country_model.dart';

class ApiService {
  static const String baseUrl = 'https://restcountries.com/v2';

  Future<List<Country>> getAllCountries() async {
    try {
      print(' Fetching all countries...');
      
      final String url = '$baseUrl/all?fields=name,capital,region,population,area,flags,languages,currencies';
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        
        List<Country> countries = [];
        for (var item in data) {
          try {
            countries.add(Country.fromJson(item));
          } catch (e) {
            print(' Error in country: $e');
          }
        }
        
        print(' Successfully fetched ${countries.length} countries');
        return countries;
      } else {
        print('Failed to fetch all countries: ${response.statusCode}');
        throw Exception('Failed to load data');
      }
    } catch (e) {
      print(' Error: $e');
      throw Exception('Connection error: $e');
    }
  }

  Future<List<Country>> getCountriesByRegion(String region) async {
    try {
      print('🔍 Fetching countries from region: $region');
      
      final String url = '$baseUrl/region/$region?fields=name,capital,region,population,area,flags,languages,currencies';
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        
        List<Country> countries = [];
        for (var item in data) {
          try {
            countries.add(Country.fromJson(item));
          } catch (e) {
            print(' Error in country: $e');
          }
        }
        
        return countries;
      } else {
        print(' Failed to fetch region countries: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      print(' Error: $e');
      return [];
    }
  }
  Future<List<Country>> searchCountries(String query) async {
    try {
      if (query.isEmpty) return [];
      
      print('🔍 Searching for: $query');
      final String url = '$baseUrl/name/$query?fields=name,capital,region,population,area,flags,languages,currencies';
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        
        List<Country> countries = [];
        for (var item in data) {
          try {
            countries.add(Country.fromJson(item));
          } catch (e) {
            print(' Error in country: $e');
          }
        }
        
        return countries;
      } else {
        return [];
      }
    } catch (e) {
      print(' Search error: $e');
      return [];
    }
  }
}