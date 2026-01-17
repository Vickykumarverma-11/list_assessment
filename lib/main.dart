import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'data/datasources/product_local_datasource.dart';
import 'data/repositories/product_repository_impl.dart';
import 'domain/usecases/get_products_usecase.dart';
import 'presentation/bloc/product_bloc.dart';
import 'presentation/screens/product_list_screen.dart';
import 'presentation/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Product Catalog',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: BlocProvider(
        create: (_) => ProductBloc(
          getProductsUseCase: GetProductsUseCase(
            ProductRepositoryImpl(
              ProductLocalDataSource(),
            ),
          ),
        ),
        child: const ProductListScreen(),
      ),
    );
  }
}
