import 'package:flutter/material.dart';

class CustomCategoryTitle extends StatelessWidget {

  final int color;
  final String titleText;


  const CustomCategoryTitle({super.key,required this.color,required this.titleText});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 10),
      padding: EdgeInsets.symmetric(
        horizontal: 10,vertical: 4,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: Color(color)),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(titleText),
    );

  }
}
