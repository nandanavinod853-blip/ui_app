import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:ui_app/sample_data/address.dart';
import 'package:ui_app/sample_data/favorite_model.dart';
import 'package:ui_app/screens/amazon_address_page.dart';
import 'package:ui_app/screens/authentication/log_in_page.dart';
import 'package:ui_app/screens/authentication/sign_up_page.dart';
import 'package:ui_app/screens/details_screen.dart';
import 'package:ui_app/screens/root_screen.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(AddressAdapter());
  await Hive.openBox<Address>("addresses");
  Hive.registerAdapter(FavoriteModelAdapter());
  await Hive.openBox<FavoriteModel>('favorite');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home:RootScreen(),
    );
  }
}
