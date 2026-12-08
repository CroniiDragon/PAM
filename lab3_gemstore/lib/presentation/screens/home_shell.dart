import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../logic/favorites/favorites_cubit.dart';
import 'catalog_screen.dart';
import 'favorites_screen.dart';

/// Cadrul principal: BottomNavigationBar între Catalog și Favorite.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // IndexedStack păstrează starea (scroll, căutare) a fiecărui tab.
      body: IndexedStack(
        index: _index,
        children: const [CatalogScreen(), FavoritesScreen()],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.storefront_outlined),
            selectedIcon: Icon(Icons.storefront),
            label: 'Catalog',
          ),
          NavigationDestination(
            icon: BlocBuilder<FavoritesCubit, Set<String>>(
              builder: (context, favorites) => Badge(
                isLabelVisible: favorites.isNotEmpty,
                label: Text('${favorites.length}'),
                child: const Icon(Icons.favorite_border),
              ),
            ),
            selectedIcon: const Icon(Icons.favorite),
            label: 'Favorite',
          ),
        ],
      ),
    );
  }
}
