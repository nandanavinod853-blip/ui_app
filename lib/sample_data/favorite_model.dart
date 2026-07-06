import 'package:hive/hive.dart';
import 'package:ui_app/sample_data/products.dart';

part 'favorite_model.g.dart';

@HiveType(typeId: 2)
class FavoriteModel {

  @HiveField(0)
  final Product product;

  FavoriteModel({
    required this.product,
});
}