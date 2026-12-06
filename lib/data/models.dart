import 'dart:convert';
import 'dart:typed_data';

/// Decodes a base64 image column from the API; null when absent or broken.
Uint8List? _decodeImage(Object? value) {
  if (value is! String || value.isEmpty) return null;
  try {
    return base64Decode(base64.normalize(value.replaceAll(RegExp(r'\s'), '')));
  } on FormatException {
    return null;
  }
}

String _text(Object? value) => value?.toString().trim() ?? '';

class Category {
  const Category({required this.id, required this.name, this.image});

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: _text(json['id_category']),
    name: _text(json['category_name']),
    image: _decodeImage(json['category_image']),
  );

  final String id;
  final String name;
  final Uint8List? image;
}

class Destination {
  const Destination({
    required this.id,
    required this.name,
    required this.description,
    required this.address,
    this.openingHours = '',
    this.latitude,
    this.longitude,
    this.cover,
    this.banner,
    this.asset,
  });

  factory Destination.fromJson(Map<String, dynamic> json) => Destination(
    id: _text(json['id_destination']),
    name: _text(json['destination_name']),
    description: _text(json['destination_description']),
    address: _text(json['destination_address']),
    openingHours: _text(json['destination_operational_hour']),
    latitude: double.tryParse(_text(json['latitude'])),
    longitude: double.tryParse(_text(json['longitude'])),
    cover: _decodeImage(json['destination_image_1']),
    banner: _decodeImage(json['destination_image_3']),
  );

  final String id;
  final String name;
  final String description;
  final String address;
  final String openingHours;
  final double? latitude;
  final double? longitude;

  /// Images from the API.
  final Uint8List? cover;
  final Uint8List? banner;

  /// Bundled image, used by the sample data.
  final String? asset;

  bool get hasLocation => latitude != null && longitude != null;
}
