import 'package:hive/hive.dart';
import 'package:ui_app/sample_data/products.dart';

part 'orders.g.dart';

@HiveType(typeId: 3)
class Orders {
  @HiveField(0)
  final Product product;

  Orders({
    required this.product,

});
}