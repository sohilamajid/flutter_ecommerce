import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_iti/ecommerce/features/home/presenation/cubit/product_cubit.dart';
import 'widgets/product_card.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key, required this.category});
  final String category;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductCubit, ProductState>(
      builder: (context, state) {
        if (state is ProductLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is ProductError) {
          return Center(child: Text('Error: ${state.message}'));
        } else if (state is ProductLoaded) {
          final all = state.products;
          final items =
              all
                  .where(
                    (p) => p.category?.toLowerCase() == category.toLowerCase(),
                  )
                  .toList();
          if (items.isEmpty) return const Center(child: Text('No products'));

          return GridView.builder(
            padding: const EdgeInsets.all(10),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 0.5,
            ),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final product = items[index];
              return ProductCard(product: product);
            },
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
