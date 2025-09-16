import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../logic/cubit/product_cubit.dart';

class SearchFilterSection extends StatefulWidget {
  const SearchFilterSection({super.key});

  @override
  State<SearchFilterSection> createState() => _SearchFilterSectionState();
}

class _SearchFilterSectionState extends State<SearchFilterSection> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      // Search Bar
      child: Column(
        children: [
          // Search Bar
          SearchBar(
            controller: _searchController,
            onChanged: (query) {
              context.read<ProductCubit>().searchProducts(query);
            },
          ),

          const SizedBox(height: 12),

        ],
      ),
    );
  }
}