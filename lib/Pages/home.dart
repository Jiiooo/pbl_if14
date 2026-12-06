import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/models.dart';
import '../data/repository.dart';
import '../theme.dart';
import '../widgets/common.dart';

class Home extends StatelessWidget {
  const Home({super.key, required this.repository});

  final Repository repository;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: LoadedSlivers<Destination>(
          load: repository.iconicPlaces,
          leading: [
            const SliverToBoxAdapter(child: _Hero()),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(Gap.m, Gap.l, Gap.m, 0),
                child: Semantics(
                  header: true,
                  child: Text(
                    'Iconic places',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
              ),
            ),
          ],
          itemBuilder: (_, destination) => DestinationCard(destination),
        ),
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero();

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Stack(
      children: [
        const Positioned.fill(
          child: ExcludeSemantics(
            child: Picture(asset: 'assets/images/bg1.png'),
          ),
        ),
        // Scrim keeps white text readable over the photo.
        const Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0x66000000),
                  Color(0x22000000),
                  Color(0xCC000000),
                ],
              ),
            ),
          ),
        ),
        SafeArea(
          bottom: false,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minHeight: 240,
              minWidth: double.infinity,
            ),
            child: Padding(
              padding: const EdgeInsets.all(Gap.l),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Guide ME',
                    style: text.titleMedium?.copyWith(color: Colors.white),
                  ),
                  const SizedBox(height: 96),
                  Text(
                    'Welcome, explorer',
                    style: text.headlineMedium?.copyWith(color: Colors.white),
                  ),
                  const SizedBox(height: Gap.s),
                  Text(
                    "Let's visit destinations on Batam Island",
                    style: text.bodyMedium?.copyWith(color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
