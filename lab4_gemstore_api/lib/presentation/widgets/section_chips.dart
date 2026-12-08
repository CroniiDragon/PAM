import 'package:flutter/material.dart';

import '../../domain/entities/entities.dart';

/// Chips pentru secțiunile feed-ului. [selected] == null => niciuna selectată.
class SectionChips extends StatelessWidget {
  final ProductSection? selected;
  final ValueChanged<ProductSection> onSelected;

  const SectionChips({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  static IconData _iconFor(ProductSection s) => switch (s) {
        ProductSection.featured => Icons.auto_awesome_outlined,
        ProductSection.recommended => Icons.thumb_up_alt_outlined,
      };

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: ProductSection.values.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final s = ProductSection.values[i];
          final isSelected = s == selected;
          final color = isSelected ? Colors.white : const Color(0xFF33333B);
          return ChoiceChip(
            avatar: Icon(_iconFor(s), size: 18, color: color),
            label: Text(s.label),
            selected: isSelected,
            showCheckmark: false,
            labelStyle: TextStyle(color: color),
            onSelected: (_) => onSelected(s),
          );
        },
      ),
    );
  }
}
