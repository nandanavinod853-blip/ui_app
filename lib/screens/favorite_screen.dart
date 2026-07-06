import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:ui_app/sample_data/favorite_model.dart';
import 'package:ui_app/sample_data/products.dart';
import 'package:ui_app/services/favorite_service.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  @override
  Widget build(BuildContext context) {
    final favorite = products.where((p) => p.isFavorite).toList();
    return Scaffold(
      appBar: AppBar(
        title: Text("My favorite items",style: TextStyle(fontWeight: FontWeight.bold),),
      ),

      body: ValueListenableBuilder<Box<FavoriteModel>>
        (valueListenable:  FavoriteService.favoriteBox.listenable(),
          builder: (context,box,child) {
            final items = box.values.toList();
            if (items.isEmpty) {
              return const Center(
                child: Text("No Favorites",),
              );
            }

            return SingleChildScrollView(

              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: GridView.builder(
                    itemCount: items.length,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 3,
                        mainAxisSpacing: 3,
                        mainAxisExtent: 300),
                    itemBuilder: (context, index) {
                      final product = items[index].product;
                      return Container(
                          padding: EdgeInsets.all(2),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 5,
                            children: [
                              Stack(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.vertical(
                                        top: Radius.circular(20)),
                                    child: Image(
                                      image: AssetImage(favorite[index].image),
                                      fit: BoxFit.cover,
                                      height: 80,),
                                  ),
                                  Positioned(right: 10, top: 10, child:
                                  IconButton(onPressed: () async {
                                    product.isFavorite = false;
                                    await FavoriteService.remove(product,);
                                  },
                                      icon: Icon(Icons.favorite,
                                        color: products[index].isFavorite
                                            ? Colors.red
                                            : Colors.greenAccent,))),
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  spacing: 5,
                                  children: [
                                    Text(favorite[index].name, style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold),),
                                    Text(favorite[index].description),
                                    Text("\$${favorite[index].price}"),
                                  ],
                                ),
                              )

                            ],
                          )
                      );
                    }
                ),
              ),
            );
          }));

  }
}







