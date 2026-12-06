import 'dart:convert';

import 'package:flutter/foundation.dart' show debugPrint;
import 'package:http/http.dart' as http;

import '../conn/conn.dart' as conn;
import 'models.dart';
import 'sample_data.dart';

/// A list plus whether it came from the bundled sample content.
class Loaded<T> {
  const Loaded(this.items, {this.isSample = false});

  final List<T> items;
  final bool isSample;
}

class Repository {
  Repository({http.Client? client, this.timeout = const Duration(seconds: 6)})
    : _client = client ?? http.Client();

  final http.Client _client;
  final Duration timeout;

  Future<Loaded<Destination>> iconicPlaces() =>
      _load(conn.iconicPlacesUrl, Destination.fromJson, sampleIconic);

  Future<Loaded<Category>> categories() =>
      _load(conn.categoriesUrl, Category.fromJson, sampleCategories);

  Future<Loaded<Destination>> destinations(String categoryId) => _load(
    conn.destinationsUrl(categoryId),
    Destination.fromJson,
    sampleDestinations[categoryId] ?? const [],
  );

  Future<Loaded<T>> _load<T>(
    Uri url,
    T Function(Map<String, dynamic>) parse,
    List<T> fallback,
  ) async {
    try {
      final response = await _client.get(url).timeout(timeout);
      if (response.statusCode != 200) {
        throw http.ClientException('HTTP ${response.statusCode}', url);
      }
      final data = jsonDecode(response.body) as List<dynamic>;
      return Loaded([
        for (final row in data) parse(row as Map<String, dynamic>),
      ]);
    } catch (error) {
      // Network, HTTP and malformed-payload failures all fall back.
      debugPrint('Using sample data for $url: $error');
      return Loaded(fallback, isSample: true);
    }
  }
}
