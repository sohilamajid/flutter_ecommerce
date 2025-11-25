import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_iti/ecommerce/core/data/api_service.dart';
import 'package:flutter_iti/ecommerce/features/home/data/datasources/product_remote_data_source.dart';
import 'package:flutter_iti/ecommerce/features/home/data/repositories/product_repository.dart';
import 'package:flutter_iti/ecommerce/features/home/presenation/cubit/category_cubit.dart';
import 'package:flutter_iti/ecommerce/features/home/presenation/cubit/product_cubit.dart';
import 'package:flutter_iti/ecommerce/features/home/presenation/view/product_screen_with_tabs.dart';
import 'package:flutter_iti/ecommerce/features/home/presenation/view/products_screen.dart';

class ProductScreenWrapper extends StatelessWidget {
  const ProductScreenWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    // final favBox = Hive.box<FavoriteItem>('favorites');
    // final cartBox = Hive.box<CartItem>('cart');
    final api = ApiService();
    final remote = ProductRemoteDataSource(api);
    final repo = ProductRepository(remote);

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ProductCubit(repo)..fetchProducts()),
        BlocProvider(create: (_) => CategoryCubit(repo)..fetchCategories()),
        // BlocProvider(create: (_) => CartCubit(cartBox)),
        // BlocProvider(create: (_) => FavoritesCubit(favBox)),
      ],
      child: const SafeArea(child: ProductsScreenWithTabs()),
    );
  }
}
