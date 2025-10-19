import 'package:flutter/material.dart';

Widget firstCard() {
  return Card(
    color: Colors.white,
    margin: const EdgeInsets.all(10.0),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.0)),
    child: Column(
      children: [
        ListTile(
          leading: const Icon(
            Icons.shopping_cart_outlined, // Icon for shopping cart/delivery
            color: Colors.black,
          ),
          title: Text('Free delivery', style: TextStyle(fontSize: 16.0)),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16.0),
        ),
        const Divider(
          height: 1, // Thickness of the divider
          indent: 0, // Indent from the left (matches ListTile padding)
          endIndent: 0, // Indent from the right
          color: Colors.grey,
        ),
        ListTile(
          leading: const Icon(
            Icons.fire_truck, // Icon for shopping cart/delivery
            color: Colors.black,
          ),
          title: Text('Free Return', style: TextStyle(fontSize: 16.0)),
          contentPadding: const EdgeInsets.symmetric(horizontal: 10.0),
          trailing: Text(
            "view return police",
            style: TextStyle(fontSize: 15, color: Colors.blueGrey[200]),
          ),
        ),
      ],
    ),
  );
}

Widget SecCard() {
  return Card(
    color: Colors.white,
    margin: const EdgeInsets.all(10.0),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.0)),
    child: Column(
      children: [
        ListTile(
          leading: const Icon(
            Icons.list_outlined, // Icon for shopping cart/delivery
            color: Colors.black,
          ),
          title: Text('Product Details', style: TextStyle(fontSize: 16.0)),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16.0),
        ),
        const Divider(
          height: 1, // Thickness of the divider
          indent: 0, // Indent from the left (matches ListTile padding)
          endIndent: 0, // Indent from the right
          color: Colors.grey,
        ),
        ListTile(
          leading: const Icon(
            Icons
                .star_border_purple500_rounded, // Icon for shopping cart/delivery
            color: Colors.black,
          ),
          title: Text('Brand', style: TextStyle(fontSize: 16.0)),
          contentPadding: const EdgeInsets.symmetric(horizontal: 10.0),
          trailing: Icon(Icons.arrow_drop_down),
        ),
        const Divider(
          height: 1, // Thickness of the divider
          indent: 0, // Indent from the left (matches ListTile padding)
          endIndent: 0, // Indent from the right
          color: Colors.grey,
        ),
        ListTile(
          leading: const Icon(
            Icons.remove_outlined, // Icon for shopping cart/delivery
            color: Colors.black,
          ),
          title: Text('Sized AND Fit', style: TextStyle(fontSize: 16.0)),
          contentPadding: const EdgeInsets.symmetric(horizontal: 10.0),
          trailing: Icon(Icons.arrow_drop_down),
        ),
        const Divider(
          height: 1, // Thickness of the divider
          indent: 0, // Indent from the left (matches ListTile padding)
          endIndent: 0, // Indent from the right
          color: Colors.grey,
        ),
        ListTile(
          leading: const Icon(
            Icons.history, // Icon for shopping cart/delivery
            color: Colors.black,
          ),
          title: Text('History', style: TextStyle(fontSize: 16.0)),
          contentPadding: const EdgeInsets.symmetric(horizontal: 10.0),
          trailing: Icon(Icons.arrow_drop_down),
        ),
      ],
    ),
  );
}
