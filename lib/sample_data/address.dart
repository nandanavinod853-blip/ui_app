
import 'package:hive/hive.dart';
import 'package:ui_app/sample_data/products.dart';

part 'address.g.dart';

  @HiveType(typeId: 0)
  class Address {

  @HiveField(0)
  final String name;
  @HiveField(1)
  final String phone;
  @HiveField(2)
  final String addres;
  @HiveField(3)
  final String city;
  @HiveField(4)
  final String pin;

  Address({
    required this.name,
    required this.phone,
    required this.addres,
    required this.city,
    required this.pin,
  });
}


List<Address> ad = [];


