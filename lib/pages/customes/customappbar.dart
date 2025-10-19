import 'package:flutter/material.dart';

class Customappbar extends StatelessWidget implements PreferredSizeWidget {
  Customappbar({
    super.key,
    required this.preicon,
    required this.title,
    required this.sericon,
    this.onPressed,
  });

  @override
  Size get preferredSize => const Size.fromHeight(60);

  String title;
  IconData? preicon;
  IconData? sericon;
  Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      scrolledUnderElevation: 0.0,
      toolbarHeight: preferredSize.height,
      leading: SizedBox.shrink(),
      leadingWidth: 0.0,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(
            onTap: onPressed != null ? () => onPressed!() : null,
            child: Icon(preicon),
          ),
          Text(
            title,
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.w700),
          ),
          Icon(sericon),
        ],
      ),
    );
  }
}
