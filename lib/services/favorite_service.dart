

import 'package:hive/hive.dart';
import 'package:ui_app/sample_data/favorite_model.dart';
import 'package:ui_app/sample_data/products.dart';

class FavoriteService {
  static final Box<FavoriteModel> favoriteBox =
      Hive.box<FavoriteModel>('favorite');

  static Future<void> add(Product product) async{

    bool exists = favoriteBox.values.any(
        (item) => item.product.id == product.id,
    );

    if(!exists){
      await favoriteBox.add(FavoriteModel(product: product),);
    }
  }
  static Future<void> remove(Product product) async{

    final key = favoriteBox.keys.firstWhere((key) =>
    favoriteBox.get(key)!.product.id == product.id);

    await favoriteBox.delete(key);
  }
}