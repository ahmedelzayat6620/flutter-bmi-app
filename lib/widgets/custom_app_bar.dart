
import 'package:bmi_app/screens/home_screen.dart';
import 'package:flutter/material.dart';




class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
const CustomAppBar({super.key});

@override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Color(0xff24263B),
      centerTitle: true,
      shadowColor: Color(0xff000000),
      title: Text(
        "BMI Calculator",
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ), // text
    );
  }

  @override
  Size get preferredSize => Size(double.infinity, 50);
}
