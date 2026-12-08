import 'package:flutter/material.dart';

import '../../data/models/models.dart';

/// Listă orizontală de categorii. [selectedId] == null => nicio categorie selectată.
class CategoryChips extends StatelessWidget {
  final List<Category> categories;
  final String? selectedId;
  final ValueChanged<String> onSelected;

  const CategoryChips({
    super.key,
    required this.categories,
    required this.selectedId,
    required this.onSelected,
  });

  static IconData _iconFor(String id) => switch (id) {
        'women' => Icons.woman,
        'men' => Icons.man,
        'accessories' => Icons.watch_outlined,
        'beauty' => Icons.face_retouching_natural,
        _ => Icons.category_outlined,
      };

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final c = categories[i];
          final selected = c.id == selectedId;
          return ChoiceChip(
            avatar: Icon(
              _iconFor(c.id),
              size: 18,
              color: selected ? Colors.white : const Color(0xFF33333B),
            ),
            label: Text(c.name),
            selected: selected,
            showCheckmark: false,
            labelStyle: TextStyle(
              color: selected ? Colors.white : const Color(0xFF33333B),
            ),
            onSelected: (_) => onSelected(c.id),
          );
        },
      ),
    );
  }
}
