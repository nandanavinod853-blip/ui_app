import 'package:hive/hive.dart';

part "products.g.dart";


@HiveType(typeId: 1)
class Product {
  @HiveField(0)
  final int id;
  @HiveField(1)
  final String name;
  @HiveField(2)
  final String image;
  @HiveField(3)
  final double price;
  @HiveField(4)
  final String category;
  @HiveField(5)
  final String description;
  @HiveField(6)
  final double rating;
  @HiveField(7)
  final int stock;
  @HiveField(8)
  final String brand;
  @HiveField(9)
  bool isFavorite;
  @HiveField(10)
   int quantity;

  Product({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    required this.category,
    required this.description,
    required this.rating,
    required this.stock,
    required this.brand,
    this.isFavorite = false,
     this.quantity = 1
  });
}


final List<Product> products = [
  Product(
    id: 1,
    name: 'Urban Travel Backpack',
    image: 'assets/images/images (1).jpg',
    price: 1499.0,
    category: 'Bags',
    description:
    'A spacious backpack suitable for college, office, and travel.',
    rating: 4.5,
    stock: 25,
    brand: 'SkyBags',
    isFavorite: false,
  ),
  Product(
    id: 2,
    name: 'Wireless Earbuds Pro',
    image: 'assets/images/earbuds.jpg',
    price: 2499.0,
    category: 'Electronics',
    description:
    'Compact wireless earbuds with crystal clear sound and long battery life.',
    rating: 4.3,
    stock: 18,
    brand: 'Boat',
    isFavorite: true,
  ),
  Product(
    id: 3,
    name: 'Noise Cancelling Headphones',
    image: 'assets/images/headphones.jpg',
    price: 3999.0,
    category: 'Electronics',
    description:
    'Premium headphones with active noise cancellation technology.',
    rating: 4.7,
    stock: 12,
    brand: 'Sony',
    isFavorite: false,
  ),
  Product(
    id: 4,
    name: 'Gaming Headset X',
    image: 'assets/images/gaming.jpg',
    price: 2999.0,
    category: 'Gaming',
    description:
    'Comfortable gaming headset with immersive surround sound.',
    rating: 4.4,
    stock: 15,
    brand: 'HyperX',
    isFavorite: false,
  ),
  Product(
    id: 5,
    name: 'Studio Monitor Headphones',
    image: 'assets/images/studio.jpg',
    price: 4999.0,
    category: 'Audio',
    description:
    'Professional-grade headphones designed for music production.',
    rating: 4.8,
    stock: 8,
    brand: 'Audio-Technica',
    isFavorite: true,
  ),
  Product(
    id: 6,
    name: 'Bluetooth Headphones Lite',
    image: 'assets/images/bluetoothlight.jpg',
    price: 3499.0,
    category: 'Electronics',
    description:
    'Lightweight Bluetooth headphones with excellent battery life.',
    rating: 4.2,
    stock: 0,
    brand: 'JBL',
    isFavorite: false,
  ),
];

List<Product> favorite = [];
List<Product> cartitems = [];
List<Product> orderList = [];
