import 'package:flutter/material.dart';

import '../theme.dart';

const _team = [
  (name: 'Januar Rio Grace Sitorus', instagram: '@jiiooo_reef', photo: 'rio2'),
  (name: 'Mohd. Azriqin', instagram: '@qinshibe._', photo: 'azriqin'),
  (
    name: 'Raja Muhammad Farhan Zahputra',
    instagram: '@raja.farhan',
    photo: 'raja1',
  ),
  (name: 'Febriadi Lesmana', instagram: '@w.p3bz_', photo: 'febri'),
];

class AboutUs extends StatelessWidget {
  const AboutUs({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('About us')),
      body: ListView(
        padding: const EdgeInsets.all(Gap.m),
        children: [
          Text(
            'Guide ME is a tour guide app for Batam, built as a '
            'project-based learning (PBL) team project.',
            style: theme.textTheme.bodyLarge,
          ),
          const SizedBox(height: Gap.m),
          for (final member in _team) ...[
            Card(
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: Gap.m,
                  vertical: Gap.s,
                ),
                leading: CircleAvatar(
                  radius: 28,
                  backgroundImage: ResizeImage(
                    AssetImage('assets/images/${member.photo}.jpg'),
                    width: 192,
                  ),
                ),
                title: Text(member.name, style: theme.textTheme.titleMedium),
                subtitle: Text('Instagram ${member.instagram}'),
              ),
            ),
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}
