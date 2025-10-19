import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class CustomModel extends StatelessWidget {
  CustomModel({
    super.key,
    required this.image,
    required this.text,
    required this.price,
    this.ontap,
  });

  String image;
  String text;
  String price;
  VoidCallback? ontap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      child: Column(
        children: [
          Container(
            height: 255,
            width: 200,
            decoration: BoxDecoration(
              color: Color(0xffECECEC),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Image.asset(image),
          ),
          Text(
            text,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 8.0, right: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  price,
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                IconButton(onPressed: () {}, icon: Icon(Icons.favorite)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class modellist {
  final int? id;
  modellist({required this.id});
}
