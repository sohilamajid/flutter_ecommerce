import 'package:bloc/bloc.dart';
import 'package:flutter_iti/ecommerce/features/home/data/models/product_model.dart';
import 'package:flutter_iti/ecommerce/features/home/data/repositories/product_repository.dart';
import 'package:meta/meta.dart';

part 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  final ProductRepository repo;
  ProductCubit(this.repo) : super(ProductInitial());

  Future<void> fetchProducts() async {
    emit(ProductLoading());
    try {
      print("loading----------------------------------");
      final list = await repo.getAllProducts();

      emit(ProductLoaded(list));
    } catch (e) {
      emit(ProductError(e.toString()));
    }
  }
}
