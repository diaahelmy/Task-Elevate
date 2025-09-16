import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_elevate/logic/cubit/product_state.dart';
import '../../data/repositories/product_repository.dart';
import '../../data/models/product.dart';



class ProductCubit extends Cubit<ProductState> {
  final ProductRepository repository;

  ProductCubit(this.repository) : super(ProductInitial());

  Future<void> loadProducts() async {
    try {
      emit(ProductLoading());
      final products = await repository.fetchProducts();

      emit(ProductLoaded(
        products: products,
        filteredProducts: products,
      ));
    } catch (e) {
      emit(ProductError(e.toString()));
    }
  }

  void searchProducts(String query) {
    final currentState = state;
    if (currentState is ProductLoaded) {
      final filtered = _applyFilters(
        products: currentState.products,
        searchQuery: query,
        selectedCategory: currentState.selectedCategory,
      );

      emit(currentState.copyWith(
        searchQuery: query,
        filteredProducts: filtered,
      ));
    }
  }


  List<Product> _applyFilters({
    required List<Product> products,
    required String searchQuery,
    required String selectedCategory,
  }) {
    return products.where((product) {
      final matchesSearch = searchQuery.isEmpty ||
          product.title.toLowerCase().contains(searchQuery.toLowerCase()) ||
          product.description.toLowerCase().contains(searchQuery.toLowerCase());

      final matchesCategory = selectedCategory == 'all' ||
          product.category == selectedCategory;

      return matchesSearch && matchesCategory;
    }).toList();
  }
}
