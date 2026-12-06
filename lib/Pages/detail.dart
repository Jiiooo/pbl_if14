import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../data/models.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'maps.dart';

class Detail extends StatelessWidget {
  const Detail({super.key, required this.destination});

  final Destination destination;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    return Scaffold(
      appBar: AppBar(title: const Text('Destination')),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.only(bottom: Gap.l),
          children: [
            AspectRatio(
              aspectRatio: 16 / 10,
              child: Picture(
                bytes: destination.banner ?? destination.cover,
                asset: destination.asset,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(Gap.m),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Semantics(
                    header: true,
                    child: Text(
                      destination.name,
                      style: theme.textTheme.headlineSmall,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _InfoRow(
                    icon: Icons.place_outlined,
                    text: destination.address,
                    color: muted,
                  ),
                  if (destination.openingHours.isNotEmpty)
                    _InfoRow(
                      icon: Icons.schedule,
                      text: 'Open ${destination.openingHours}',
                      color: muted,
                    ),
                  const SizedBox(height: Gap.l),
                  Text('About this place', style: theme.textTheme.titleMedium),
                  const SizedBox(height: Gap.s),
                  Text(
                    destination.description,
                    style: theme.textTheme.bodyLarge,
                  ),
                  if (destination.hasLocation) ...[
                    const SizedBox(height: Gap.l),
                    Text('Location', style: theme.textTheme.titleMedium),
                    const SizedBox(height: 12),
                    _MapPreview(destination: destination),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.text, required this.color});

  final IconData icon;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: Gap.s),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: color),
          const SizedBox(width: Gap.s),
          Expanded(
            child: Text(
              text,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: color),
            ),
          ),
        ],
      ),
    );
  }
}

class _MapPreview extends StatelessWidget {
  const _MapPreview({required this.destination});

  final Destination destination;

  @override
  Widget build(BuildContext context) {
    final position = LatLng(destination.latitude!, destination.longitude!);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: SizedBox(
            height: 200,
            // The preview is static so it never steals the page scroll.
            child: AbsorbPointer(
              child: GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: position,
                  zoom: 13,
                ),
                markers: {
                  Marker(
                    markerId: MarkerId(destination.id),
                    position: position,
                  ),
                },
                liteModeEnabled:
                    !kIsWeb && defaultTargetPlatform == TargetPlatform.android,
                zoomControlsEnabled: false,
                mapToolbarEnabled: false,
                myLocationButtonEnabled: false,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        FilledButton.icon(
          style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(48)),
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (_) => Maps(
                latitude: destination.latitude!,
                longitude: destination.longitude!,
                destinationName: destination.name,
              ),
            ),
          ),
          icon: const Icon(Icons.map_outlined),
          label: const Text('Open full map'),
        ),
      ],
    );
  }
}
