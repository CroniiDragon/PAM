import 'package:flutter/material.dart';

import '../../logic/products/product_sort.dart';

class SortMenu extends StatelessWidget {
  final ProductSort current;
  final ValueChanged<ProductSort> onSelected;

  const SortMenu({super.key, required this.current, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<ProductSort>(
      tooltip: 'Sortare',
      icon: const Icon(Icons.sort),
      initialValue: current,
      onSelected: onSelected,
      itemBuilder: (_) => [
        for (final sort in ProductSort.values)
          CheckedPopupMenuItem(
            value: sort,
            checked: sort == current,
            child: Text(sort.label),
          ),
      ],
    );
  }
}
