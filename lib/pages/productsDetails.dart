import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:runway_fashion/pages/customes/CustomCards.dart';
import 'package:runway_fashion/pages/customes/CustomModel.dart';
import 'package:runway_fashion/pages/customes/CustomfilterRow.dart';
import 'package:runway_fashion/pages/customes/customappbar.dart';

class Productsdetails extends StatefulWidget {
  Productsdetails({super.key, this.productlist});
  final CustomModel? productlist;

  @override
  State<Productsdetails> createState() => _ProductsdetailsState();
}

class _ProductsdetailsState extends State<Productsdetails> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showBottomSheet();
    });
  }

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

  void _showBottomSheet() {
    showModalBottomSheet(
      context: context,
      barrierColor: Colors.transparent,
      isScrollControlled: true,

      builder: (BuildContext context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.7,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
          ),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 50,
                      height: 8,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    widget.productlist!.text,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0, right: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          widget.productlist!.price,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Icon(Icons.favorite),
                      ],
                    ),
                  ),
                  const Gap(25),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 5),
                    width: double.infinity,
                    height: 60,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey, width: 1),
                    ),
                    child: Row(
                      children: [
                        const Text(
                          "  Select Color ",
                          style: TextStyle(fontSize: 15),
                        ),
                        const Icon(Icons.color_lens_rounded),
                        const Gap(50),
                        Container(
                          color: Colors.blueGrey[200],
                          width: 5,
                          height: 30,
                        ),
                        const Gap(50),
                        const Text(
                          "Select Size ",
                          style: TextStyle(fontSize: 15),
                        ),
                        const Icon(Icons.api_rounded),
                      ],
                    ),
                  ),
                  const Gap(15),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 5),
                    width: double.infinity,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Center(
                      child: Text(
                        "ADD TO CART",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ),
                  const Gap(5),
                  firstCard(),
                  const Gap(8),
                  const Text(
                    "About Product",
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      color: Colors.black87,
                    ),
                  ),
                  const Gap(8),
                  SecCard(),
                  const Gap(8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        "You Maight Also Like",
                        textAlign: TextAlign.left,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          color: Colors.black87,
                        ),
                      ),
                      Text(
                        "View More",
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                  const Gap(10),
                  SizedBox(
                    height: 280,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: modellist.length,
                      itemBuilder: (context, index) {
                        return SizedBox(
                          width: 250,
                          child: Container(
                            height: 255,
                            width: 200,
                            margin: const EdgeInsets.only(right: 10),
                            decoration: BoxDecoration(
                              color: const Color(0xffECECEC),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Image.asset(modellist[index].image),
                          ),
                        );
                      },
                    ),
                  ),
                  const Gap(30),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: Customappbar(
        onPressed: () => Navigator.pop(context),
        preicon: Icons.arrow_back,
        title: "Men",
        sericon: Icons.shopping_bag_rounded,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Customfilterrow(),
            Image.asset(
              widget.productlist!.image,
              height: 500,
              fit: BoxFit.cover,
            ),
          ],
        ),
      ),
    );
  }
}
