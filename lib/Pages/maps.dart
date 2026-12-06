import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class Maps extends StatelessWidget {
  const Maps({
    super.key,
    required this.latitude,
    required this.longitude,
    required this.destinationName,
  });

  final double latitude;
  final double longitude;
  final String destinationName;

  @override
  Widget build(BuildContext context) {
    final position = LatLng(latitude, longitude);
    return Scaffold(
      appBar: AppBar(title: Text(destinationName)),
      body: SafeArea(
        top: false,
        child: GoogleMap(
          mapType: MapType.hybrid,
          initialCameraPosition: CameraPosition(target: position, zoom: 17),
          markers: {
            Marker(
              markerId: const MarkerId('destination'),
              position: position,
              infoWindow: InfoWindow(title: destinationName),
            ),
          },
        ),
      ),
    );
  }
}
