// main.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'data/repositories/product_repository.dart';
import 'logic/cubit/product_cubit.dart';
import 'presentation/screens/products_list_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (_) => ProductRepository(),
      child: BlocProvider(
        create: (context) => ProductCubit(context.read<ProductRepository>())..loadProducts(),
        child: const MaterialApp(
          debugShowCheckedModeBanner: false,
          home: ProductsListScreen(),
        ),
      ),
    );
  }
}
