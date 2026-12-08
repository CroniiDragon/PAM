import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/entities.dart';
import '../cubits/products/products_cubit.dart';
import '../cubits/products/products_state.dart';
import '../widgets/section_chips.dart';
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
        title: BlocSelector<ProductsCubit, ProductsState, String>(
          selector: (state) =>
              state is ProductsData ? state.storeName : 'GemStore',
          builder: (context, name) =>
              Text(name, style: const TextStyle(fontWeight: FontWeight.w800)),
        ),
        actions: [
          BlocBuilder<ProductsCubit, ProductsState>(
            builder: (context, state) => state is ProductsData
                ? SortMenu(current: state.sort, onSelected: cubit.changeSort)
                : const SizedBox.shrink(),
          ),
          PopupMenuButton<String>(
            tooltip: 'Mai multe',
            onSelected: (_) => cubit.load(),
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'reload', child: Text('Reîncarcă datele')),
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
          child: SectionChips(
            selected: data.section,
            onSelected: cubit.selectSection,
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
                    ? 'Încearcă alt termen de căutare sau altă secțiune.'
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
