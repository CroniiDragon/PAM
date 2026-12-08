import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'core/app_theme.dart';
import 'data/datasources/product_remote_data_source.dart';
import 'data/repositories/product_repository_impl.dart';
import 'domain/repositories/product_repository.dart';
import 'domain/usecases/get_catalog.dart';
import 'domain/usecases/get_product_details.dart';
import 'presentation/cubits/favorites/favorites_cubit.dart';
import 'presentation/cubits/products/products_cubit.dart';
import 'presentation/screens/home_shell.dart';

/// Composition root: aici se leagă straturile (injectare manuală).
/// [repository] poate fi înlocuit în teste.
class GemStoreApp extends StatelessWidget {
  final SharedPreferences prefs;
  final ProductRepository? repository;

  const GemStoreApp({super.key, required this.prefs, this.repository});

  @override
  Widget build(BuildContext context) {
    final repo = repository ??
        ProductRepositoryImpl(ProductRemoteDataSource(http.Client()));
    final getCatalog = GetCatalog(repo);
    final getDetails = GetProductDetails(repo);

    return RepositoryProvider.value(
      value: getDetails,
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => ProductsCubit(getCatalog)..load()),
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
