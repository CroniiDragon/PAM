import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/app_theme.dart';
import '../../logic/favorites/favorites_cubit.dart';

/// Buton inimă care se reconstruiește doar când se schimbă favoritul [productId].
class FavoriteButton extends StatelessWidget {
  final String productId;
  final double size;

  const FavoriteButton({super.key, required this.productId, this.size = 20});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<FavoritesCubit, Set<String>, bool>(
      selector: (favorites) => favorites.contains(productId),
      builder: (context, isFavorite) {
        return Material(
          color: Colors.white.withValues(alpha: 0.9),
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: () => context.read<FavoritesCubit>().toggle(productId),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                size: size,
                color: isFavorite ? AppTheme.accent : AppTheme.ink,
              ),
            ),
          ),
        );
      },
    );
  }
}
