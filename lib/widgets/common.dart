import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../Pages/detail.dart';
import '../data/models.dart';
import '../data/repository.dart';
import '../theme.dart';

/// An API or bundled image, with a themed placeholder when there is none.
class Picture extends StatelessWidget {
  const Picture({
    super.key,
    this.bytes,
    this.asset,
    this.icon = Icons.landscape_outlined,
  });

  final Uint8List? bytes;
  final String? asset;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final placeholder = ColoredBox(
      color: colors.secondaryContainer,
      child: Center(
        child: Icon(icon, size: 32, color: colors.onSecondaryContainer),
      ),
    );
    final ImageProvider? image = bytes != null
        ? MemoryImage(bytes!)
        : (asset != null ? AssetImage(asset!) : null);
    if (image == null) return placeholder;
    return Image(
      image: image,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (_, _, _) => placeholder,
    );
  }
}

/// Loads a list and renders it as slivers, with loading, empty and
/// sample-data states and pull to refresh.
class LoadedSlivers<T> extends StatefulWidget {
  const LoadedSlivers({
    super.key,
    required this.load,
    required this.itemBuilder,
    this.leading = const [],
  });

  final Future<Loaded<T>> Function() load;
  final Widget Function(BuildContext, T) itemBuilder;

  /// Slivers shown above the list in every state.
  final List<Widget> leading;

  @override
  State<LoadedSlivers<T>> createState() => _LoadedSliversState<T>();
}

class _LoadedSliversState<T> extends State<LoadedSlivers<T>> {
  late Future<Loaded<T>> _future = widget.load();

  Future<void> _reload() async {
    final next = widget.load();
    setState(() => _future = next);
    await next;
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: _reload,
      child: FutureBuilder<Loaded<T>>(
        future: _future,
        builder: (context, snapshot) {
          final data = snapshot.data;
          final loading = snapshot.connectionState != ConnectionState.done;
          return CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              ...widget.leading,
              if (loading && data == null)
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: CircularProgressIndicator(semanticsLabel: 'Loading'),
                  ),
                )
              else if (data != null) ...[
                if (data.isSample)
                  SliverToBoxAdapter(child: _SampleNotice(onRetry: _reload)),
                if (data.items.isEmpty)
                  const SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.all(Gap.l),
                      child: Text(
                        'No destinations here yet.',
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                SliverPadding(
                  padding: const EdgeInsets.all(Gap.m),
                  sliver: SliverList.separated(
                    itemCount: data.items.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) =>
                        widget.itemBuilder(context, data.items[index]),
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _SampleNotice extends StatelessWidget {
  const _SampleNotice({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(Gap.m, Gap.m, Gap.m, 0),
      child: Card(
        color: theme.colorScheme.tertiaryContainer,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(Gap.m, Gap.s, Gap.s, Gap.s),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Server unavailable. Showing sample data.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onTertiaryContainer,
                  ),
                ),
              ),
              TextButton(
                onPressed: onRetry,
                style: TextButton.styleFrom(
                  foregroundColor: theme.colorScheme.onTertiaryContainer,
                ),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A tappable row that opens a destination.
class DestinationCard extends StatelessWidget {
  const DestinationCard(this.destination, {super.key});

  final Destination destination;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute<void>(
            builder: (_) => Detail(destination: destination),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: SizedBox.square(
                  dimension: 80,
                  child: Picture(
                    bytes: destination.cover,
                    asset: destination.asset,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(destination.name, style: theme.textTheme.titleMedium),
                    const SizedBox(height: 4),
                    Text(
                      destination.address,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
