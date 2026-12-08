import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/app_theme.dart';
import 'data/repositories/product_repository.dart';
import 'logic/favorites/favorites_cubit.dart';
import 'logic/products/products_cubit.dart';
import 'presentation/screens/home_shell.dart';

class GemStoreApp extends StatelessWidget {
  final SharedPreferences prefs;

  const GemStoreApp({super.key, required this.prefs});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (_) => ProductRepository(),
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (ctx) =>
                ProductsCubit(ctx.read<ProductRepository>())..load(),
          ),
          BlocProvider(create: (_) => FavoritesCubit(prefs)),
        ],
        child: MaterialApp(
          title: 'GemStore',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          home: const HomeShell(),
        ),
      ),
    );
  }
}
