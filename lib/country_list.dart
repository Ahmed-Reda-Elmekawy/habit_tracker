import 'dart:convert';
import 'package:http/http.dart' as http;

// The lab REST Countries v3.1 endpoint is retired. This public JSON
// dataset preserves the GET / JSON / name.common learning outcome.
const countryDataUrl =
    'https://raw.githubusercontent.com/mledoze/countries/refs/heads/master/countries.json';

Future<List<String>> fetchCountries() async {
  final response = await http.get(Uri.parse(countryDataUrl))
      .timeout(const Duration(seconds: 20));
  if (response.statusCode != 200) {
    throw Exception('Failed to load countries: ${response.statusCode}');
  }
  final data = jsonDecode(utf8.decode(response.bodyBytes));
  if (data is! List) throw const FormatException('Expected country list');
  final names = data.map((entry) => entry['name']['common'] as String)
      .where((name) => name.isNotEmpty).toSet().toList()..sort();
  if (names.isEmpty) throw const FormatException('Country list is empty');
  return names;
}
