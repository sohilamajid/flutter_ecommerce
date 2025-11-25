import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_iti/ecommerce/features/fav/data/models/favourite_item.dart';
import 'package:hive/hive.dart';


class FavouritesCubit extends Cubit<List<FavoriteItem>> {
  final Box<FavoriteItem> favBox;
  FavouritesCubit(this.favBox) : super(favBox.values.toList());

  Future<void> loadFavorites() async {
    emit(favBox.values.toList());
  }

  Future<void> toggleFavorite(FavoriteItem item) async {
    if (favBox.containsKey(item.productId)) {
      await favBox.delete(item.productId);
    } else {
      await favBox.put(item.productId, item);
    }
    emit(favBox.values.toList());
  }

  bool isFavorite(int productId) => favBox.containsKey(productId);
}
