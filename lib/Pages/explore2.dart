import 'package:flutter/material.dart';

import '../data/models.dart';
import '../data/repository.dart';
import '../widgets/common.dart';

/// Destinations within one category.
class Explore2 extends StatelessWidget {
  const Explore2({super.key, required this.repository, required this.category});

  final Repository repository;
  final Category category;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(category.name)),
      body: SafeArea(
        top: false,
        child: LoadedSlivers<Destination>(
          load: () => repository.destinations(category.id),
          itemBuilder: (_, destination) => DestinationCard(destination),
        ),
      ),
    );
  }
}
