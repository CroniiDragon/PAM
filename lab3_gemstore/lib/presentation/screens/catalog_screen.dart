import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/models.dart';
import '../../logic/products/products_cubit.dart';
import '../../logic/products/products_state.dart';
import '../widgets/category_chips.dart';
import 'product_details_screen.dart';
import '../widgets/product_grid.dart';
import '../widgets/search_field.dart';
import '../widgets/sort_menu.dart';
import '../widgets/state_views.dart';

class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProductsCubit>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('GemStore',
            style: TextStyle(fontWeight: FontWeight.w800)),
        actions: [
          BlocBuilder<ProductsCubit, ProductsState>(
            builder: (context, state) => state is ProductsData
                ? SortMenu(current: state.sort, onSelected: cubit.changeSort)
                : const SizedBox.shrink(),
          ),
          PopupMenuButton<String>(
            tooltip: 'Demo',
            onSelected: (value) {
              if (value == 'error') cubit.load(simulateError: true);
              if (value == 'reload') cubit.load();
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'reload', child: Text('Reîncarcă datele')),
              PopupMenuItem(value: 'error', child: Text('Simulează eroare')),
            ],
          ),
        ],
      ),
      body: BlocBuilder<ProductsCubit, ProductsState>(
        builder: (context, state) => switch (state) {
          ProductsLoading() => const LoadingView(),
          ProductsError(:final message) =>
            ErrorView(message: message, onRetry: cubit.load),
          ProductsData() => _CatalogBody(
              state: state,
              onProductTap: (product) => openProductDetails(context, product, heroScope: 'catalog'),
            ),
        },
      ),
    );
  }
}

class _CatalogBody extends StatelessWidget {
  final ProductsData state;
  final ValueChanged<Product> onProductTap;

  const _CatalogBody({required this.state, required this.onProductTap});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProductsCubit>();
    final data = state;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: SearchField(value: data.query, onChanged: cubit.search),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 16, bottom: 12),
          child: CategoryChips(
            categories: data.categories,
            selectedId: data.categoryId,
            onSelected: cubit.selectCategory,
          ),
        ),
        Expanded(
          child: switch (data) {
            ProductsSuccess(:final products) => ProductGrid(
                products: products,
                onProductTap: onProductTap,
                heroScope: 'catalog',
              ),
            ProductsEmpty() => EmptyView(
                title: data.hasActiveFilters
                    ? 'Niciun rezultat'
                    : 'Catalogul este gol',
                message: data.hasActiveFilters
                    ? 'Încearcă alt termen de căutare sau altă categorie.'
                    : 'Momentan nu există produse.',
                actionLabel:
                    data.hasActiveFilters ? 'Resetează filtrele' : null,
                onAction: cubit.clearFilters,
              ),
          },
        ),
      ],
    );
  }
}
