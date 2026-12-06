import 'package:flutter/material.dart';

import '../data/models.dart';
import '../data/repository.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'explore2.dart';

const _categoryIcons = {
  'landmark': Icons.location_city_outlined,
  'religion': Icons.temple_buddhist_outlined,
  'beach': Icons.beach_access_outlined,
  'history': Icons.museum_outlined,
};

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key, required this.repository});

  final Repository repository;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Explore')),
      body: LoadedSlivers<Category>(
        load: repository.categories,
        leading: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: Gap.m),
              child: Text(
                'Find a place you want to go',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
          ),
        ],
        itemBuilder: (context, category) => _CategoryCard(
          category: category,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (_) =>
                  Explore2(repository: repository, category: category),
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({required this.category, required this.onTap});

  final Category category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasPhoto = category.image != null;
    final foreground = hasPhoto
        ? Colors.white
        : theme.colorScheme.onSecondaryContainer;
    return Card(
      color: theme.colorScheme.secondaryContainer,
      child: Stack(
        children: [
          if (hasPhoto) ...[
            Positioned.fill(child: Picture(bytes: category.image)),
            const Positioned.fill(child: ColoredBox(color: Color(0x80000000))),
          ],
          Material(
            type: MaterialType.transparency,
            child: InkWell(
              onTap: onTap,
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 104),
                child: Padding(
                  padding: const EdgeInsets.all(Gap.l),
                  child: Row(
                    children: [
                      Icon(
                        _categoryIcons[category.id] ?? Icons.place_outlined,
                        size: 32,
                        color: foreground,
                      ),
                      const SizedBox(width: Gap.m),
                      Expanded(
                        child: Text(
                          category.name,
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: foreground,
                          ),
                        ),
                      ),
                      Icon(Icons.chevron_right, color: foreground),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
