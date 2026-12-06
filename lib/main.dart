import 'package:flutter/material.dart';

import 'Pages/about.dart';
import 'Pages/explore.dart';
import 'Pages/home.dart';
import 'data/repository.dart';
import 'theme.dart';

void main() {
  runApp(MyApp(repository: Repository()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.repository});

  final Repository repository;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Guide ME',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(Brightness.light),
      darkTheme: buildTheme(Brightness.dark),
      home: Shell(repository: repository),
    );
  }
}

class Shell extends StatefulWidget {
  const Shell({super.key, required this.repository});

  final Repository repository;

  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int _selected = 0;

  /// Tabs are built on first visit, then kept alive.
  final Set<int> _visited = {0};

  @override
  Widget build(BuildContext context) {
    final pages = [
      Home(repository: widget.repository),
      ExplorePage(repository: widget.repository),
      const AboutUs(),
    ];
    return PopScope(
      canPop: _selected == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) setState(() => _selected = 0);
      },
      child: Scaffold(
        body: IndexedStack(
          index: _selected,
          children: [
            for (var i = 0; i < pages.length; i++)
              _visited.contains(i) ? pages[i] : const SizedBox.shrink(),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selected,
          onDestinationSelected: (index) => setState(() {
            _selected = index;
            _visited.add(index);
          }),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.explore_outlined),
              selectedIcon: Icon(Icons.explore),
              label: 'Explore',
            ),
            NavigationDestination(
              icon: Icon(Icons.group_outlined),
              selectedIcon: Icon(Icons.group),
              label: 'About',
            ),
          ],
        ),
      ),
    );
  }
}
