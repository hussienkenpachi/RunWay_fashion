import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class Customfilterrow extends StatelessWidget {
  const Customfilterrow({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(width: 1, color: Colors.black),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Row(
          children: [
            Text("Sorted by  ", style: TextStyle(fontSize: 15)),
            Icon(Icons.short_text),
            Spacer(),
            Icon(Icons.filter_list_outlined),
            Text(
              "Filter",
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
            Gap(20),
            Icon(Icons.window),
            Gap(20),
            Icon(Icons.people),
          ],
        ),
      ),
    );
  }
}
