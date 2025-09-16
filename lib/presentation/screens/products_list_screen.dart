import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../logic/cubit/product_cubit.dart';
import '../../logic/cubit/product_state.dart';
import '../widgets/SearchFilterSection.dart';
import '../widgets/products_grid.dart';

class ProductsListScreen extends StatelessWidget {
  const ProductsListScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      // app bar
      appBar: AppBar(
        title: const Text(
          'Products Store',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF2D3436),
        elevation: 0,
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Search and Filter Section
          const SearchFilterSection(),

          // Products List
          Expanded(
            child: BlocBuilder<ProductCubit, ProductState>(
              builder: (context, state) {
                if (state is ProductLoading) {
                  return const ProductsGrid(
                    products: [],
                    isLoading: true,
                  );
                } else if (state is ProductLoaded) {
                  return ProductsGrid(
                    products: state.filteredProducts,
                  );
                } else if (state is ProductError) {
                  return ProductsGrid(
                    products: [],
                    errorMessage: state.message,
                  );
                }

                return const ProductsGrid(products: []);
              },
            ),
          ),
        ],
      ),
    );
  }
}