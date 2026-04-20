import 'package:flutter/material.dart';

class GenderCustomWidet extends StatelessWidget {
  const GenderCustomWidet({
    super.key, 
    required this.pathImage, 
    required this.title,
    required this.isSelected,
  });
final String pathImage;
final String title;
final bool isSelected;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color:isSelected? Color(0xff24263B):Color(0xff333244) ,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(pathImage),
            Text(
              title,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w400,
                color: Color(0xff888C9E),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
