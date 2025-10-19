import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:runway_fashion/pages/customes/CustomModel.dart';
import 'package:runway_fashion/pages/customes/CustomfilterRow.dart';
import 'package:runway_fashion/pages/customes/customappbar.dart';
import 'package:runway_fashion/pages/productsDetails.dart';

class Categories extends StatefulWidget {
  const Categories({super.key});

  @override
  State<Categories> createState() => _CategoriesState();
}

class _CategoriesState extends State<Categories> {
  List<CustomModel> modellist = [
    CustomModel(
      image: "Images/category/models/Cloth 1.png",
      text: "Top man black",
      price: "\$200",
    ),
    CustomModel(
      image: "Images/category/models/Cloth 2.png",
      text: "Gray coat and white T-shirt",
      price: "\$260",
    ),
    CustomModel(
      image: "Images/category/models/Cloth 3.png",
      text: "Gray coat and white T-shirt",
      price: "\$150",
    ),
    CustomModel(
      image: "Images/category/models/Cloth 4.png",
      text: "Gray coat and white T-sh..",
      price: "\$200",
    ),
    CustomModel(
      image: "Images/category/models/Cloth 5.png",
      text: "Deep gray essential regulual",
      price: "\$300",
    ),
    CustomModel(
      image: "Images/category/models/Cloth 6.png",
      text: "Top man black with Trous..",
      price: "\$260",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: Customappbar(
        preicon: Icons.arrow_back,
        onPressed: () {
          Navigator.pop(context);
        },
        title: "Men",
        sericon: Icons.shopping_bag_rounded,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Customfilterrow(),
            Gap(10),
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.5,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: modellist.length,
                itemBuilder: (context, index) {
                  final item = modellist[index];
                  return CustomModel(
                    image: item.image,
                    text: item.text,
                    price: item.price,
                    ontap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) =>
                              Productsdetails(productlist: item),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
