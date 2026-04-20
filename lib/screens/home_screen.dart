import 'package:bmi_app/widgets/custom_app_bar.dart';
import 'package:bmi_app/widgets/gender_custom_widget.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var scaffold = Scaffold(
      backgroundColor: Color(0xff1c2135),
      appBar: CustomAppBar(),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          spacing: 25,
          children: [
            Expanded(
              child: Row(
                spacing: 10,
                children: [
                  GenderCustomWidet(
                    pathImage: 'assets/icones/male_icon.png',
                    title: 'Male',
                    isSelected: true,
                  ),
                  GenderCustomWidet(
                    pathImage: 'assets/icones/famale.png',
                    title: 'Famale',
                    isSelected: false,
                  ),
                ],
              ),
            ),

            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Color(0xff333244),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Height",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w300,
                        color: Color(0xff888C9E),
                      ),
                    ),
                    SizedBox(height: 6),
                    Text.rich(
                      TextSpan(
                        text: "150",
                        style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          color: Color(0xffffffff),
                        ),
                        children: [
                          TextSpan(
                            text: 'cm',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: Color(0xffffffff),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20),
                    Slider(
                      activeColor: Color(0xffE83D67),
                      inactiveColor: Color(0xffffffff),
                      value: 150,
                      onChanged: (value) {
                        print(value);
                      },
                      min: 60,
                      max: 200,
                    ),
                  ],
                ),
              ),
            ),

            Expanded(
              child: Row(
                spacing: 10,
                children: [
                  Expanded(
                    child: AgeWeightCustomWidget(
                      title: "Wight",
                      value: 90,
                      addOnPressed: () {},
                      removeOnPressed: () {},
                    ),
                  ),
                  Expanded(
                    child: AgeWeightCustomWidget(
                      title: "Age",
                      value: 24,
                      addOnPressed: () {},
                      removeOnPressed: () {},
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: MaterialButton(
        color: Color(0xffE83D67),
        height: 100,
        onPressed: () {},
        child: Text(
          'Calculate',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w600,
            color: Color(0xffffffff),
          ),
        ),
      ),
    );
    return scaffold;
  }
}

class AgeWeightCustomWidget extends StatelessWidget {
  const AgeWeightCustomWidget({
    super.key,
    required this.title,
    required this.value,
    this.addOnPressed,
    this.removeOnPressed,
  });

  final String title;
  final int value;
  final VoidCallback? addOnPressed;
  final VoidCallback? removeOnPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Color(0xff24263B),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w300,
              color: Color(0xff888C9E),
            ),
          ),
          SizedBox(height: 5),
          Text(
            value.toString(),
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.bold,
              color: Color(0xffffffff),
            ),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              FloatingActionButton(
                onPressed: addOnPressed,
                backgroundColor: Color(0xff888C9E),
                elevation: 10,
                shape: CircleBorder(),
                child: Icon(
                  Icons.add,
                  color: Color(0xffffffff),
                ),
              ),
              FloatingActionButton(
                onPressed: removeOnPressed,
                backgroundColor: Color(0xff888C9E),
                elevation: 10,
                shape: CircleBorder(),
                child: Icon(
                  Icons.remove,
                  color: Color(0xffffffff),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
