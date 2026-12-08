import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../logic/favorites/favorites_cubit.dart';
import '../../logic/products/products_cubit.dart';
import '../../logic/products/products_state.dart';
import '../widgets/product_grid.dart';
import '../widgets/state_views.dart';
import 'product_details_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final productsCubit = context.read<ProductsCubit>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorite',
            style: TextStyle(fontWeight: FontWeight.w800)),
        actions: [
          BlocBuilder<FavoritesCubit, Set<String>>(
            builder: (context, favorites) => favorites.isEmpty
                ? const SizedBox.shrink()
                : IconButton(
                    tooltip: 'Șterge toate',
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => context.read<FavoritesCubit>().clear(),
                  ),
          ),
        ],
      ),
      body: BlocBuilder<ProductsCubit, ProductsState>(
        builder: (context, state) => switch (state) {
          ProductsLoading() => const LoadingView(),
          ProductsError(:final message) =>
            ErrorView(message: message, onRetry: productsCubit.load),
          ProductsData() => BlocBuilder<FavoritesCubit, Set<String>>(
              builder: (context, favorites) {
                final products = productsCubit.allProducts
                    .where((p) => favorites.contains(p.id))
                    .toList();
                if (products.isEmpty) {
                  return const EmptyView(
                    title: 'Nu ai favorite încă',
                    message:
                        'Apasă pe inimă la un produs ca să îl găsești aici.',
                  );
                }
                return ProductGrid(
                  products: products,
                  heroScope: 'favorites',
                  onProductTap: (p) =>
                      openProductDetails(context, p, heroScope: 'favorites'),
                );
              },
            ),
        },
      ),
    );
  }
}
