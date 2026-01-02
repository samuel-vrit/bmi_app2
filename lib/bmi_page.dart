import 'dart:math';

import 'package:bmi_app/bmi_calculator.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'result_page.dart';

class BmiPage extends StatefulWidget {
  const BmiPage({super.key});

  @override
  State<BmiPage> createState() => _BmiPageState();
}

class _BmiPageState extends State<BmiPage> {
  int age = 20;
  double weight = 50;
  int height = 120;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 5,
        shadowColor: Colors.black54,
        // backgroundColor: Colors.white,
        title: Text(
          'BMI calculator',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              //age and gender
              Expanded(
                flex: 3,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    //age
                    Expanded(
                      child: ShadowContainer(
                        shadowColor: Colors.green,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Age',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              age.toString(),
                              style: TextStyle(
                                fontSize: 40,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            SizedBox(height: 5),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                RawMaterialButton(
                                  onPressed: () {
                                    age >= 100 ? age = 100 : age++;

                                    setState(() {});
                                  },
                                  elevation: 10,
                                  fillColor: Colors.white,
                                  shape: CircleBorder(),
                                  constraints: BoxConstraints(
                                    minWidth: 45,
                                    minHeight: 45,
                                  ),
                                  child: const Icon(Icons.add),
                                ),
                                SizedBox(width: 16),
                                // IconButton(
                                //   style: TextButton.styleFrom(
                                //     elevation: 5,
                                //     // shape: CircleBorder(),
                                //     backgroundColor: Colors.white,
                                //     shadowColor: Colors.black,
                                //   ),
                                //   onPressed: () {},
                                //   icon: Icon(
                                //     Icons.remove,
                                //     color: Color(0xff586ee6),
                                //   ),
                                // ),
                                RawMaterialButton(
                                  onPressed: () {
                                    age <= 1 ? age = 1 : age--;

                                    setState(() {});
                                  },
                                  elevation: 10,
                                  fillColor: Colors.white,
                                  shape: CircleBorder(),
                                  constraints: BoxConstraints(
                                    minWidth: 45,
                                    minHeight: 45,
                                  ),
                                  child: const Icon(Icons.remove),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    //gender
                    Expanded(
                      child: ShadowContainer(
                        shadowColor: Colors.purple,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Gender',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Icon(Icons.man, size: 70),
                                Icon(Icons.woman, size: 70),
                              ],
                            ),
                            SizedBox(height: 5),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 15),

              //height
              Expanded(
                flex: 3,
                child: ShadowContainer(
                  shadowColor: Colors.teal,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'Height',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                                fontSize: 22,
                              ),
                            ),
                            TextSpan(
                              text: '  Cm',
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.center,
                      //   crossAxisAlignment: CrossAxisAlignment.end,
                      //   children: [
                      //     Text(
                      //       'Height',
                      //       style: TextStyle(
                      //         fontSize: 22,
                      //         fontWeight: FontWeight.w600,
                      //       ),
                      //     ),
                      //     SizedBox(width: 10),
                      //     Text(
                      //       'Cm',
                      //       style: TextStyle(
                      //         fontSize: 16,
                      //         fontWeight: FontWeight.w600,
                      //       ),
                      //     ),
                      //   ],
                      // ),
                      RotatedBox(
                        quarterTurns: 2,
                        child: Image.asset('assets/meter_icon.png'),
                      ),
                      Container(
                        height: 100,
                        // height: 100,
                        decoration: BoxDecoration(
                          color: Color(0xff586EE6),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: RotatedBox(
                          quarterTurns: 1,
                          child: ListWheelScrollView.useDelegate(
                            physics: FixedExtentScrollPhysics(),
                            itemExtent: 50,
                            useMagnifier: true,
                            magnification: 1.5,
                            onSelectedItemChanged: (val) {
                              height = val + 50;
                            },

                            childDelegate: ListWheelChildBuilderDelegate(
                              childCount: 100,
                              builder: (context, index) {
                                return RotatedBox(
                                  quarterTurns: 3,
                                  child: Center(
                                    child: Text(
                                      (index + 50).toString(),
                                      style: TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 15),

              //weight
              Expanded(
                flex: 2,
                child: ShadowContainer(
                  width: double.infinity,
                  child: Column(
                    children: [
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'Weight',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                                fontSize: 22,
                              ),
                            ),
                            TextSpan(
                              text: '  Kg',
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        weight.toInt().toString(),
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Slider(
                        max: 150,
                        min: 20,
                        value: weight,
                        onChanged: (val) {
                          weight = val;
                          setState(() {});
                        },
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 15),

              //calculate
              CustomButton(
                buttonText: 'Calculate',
                onTap: () {
                  var bmiCalculator = BmiCalculator(
                    height: height,
                    weight: weight.toInt(),
                  );

                  var bmi = bmiCalculator.calculateBmi();

                  var rating = bmiCalculator.getRateing();

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          ResultPage(calculatedBmi: bmi.toStringAsFixed(1)),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomButton extends StatelessWidget {
  const CustomButton({required this.buttonText, this.onTap, super.key});

  final String buttonText;

  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 80,
        decoration: BoxDecoration(
          color: Color(0xff586EE6),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: Text(
            buttonText,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 32,
            ),
          ),
        ),
      ),
    );
  }
}

class ShadowContainer extends StatelessWidget {
  const ShadowContainer({
    required this.child,
    this.shadowColor = Colors.red,
    this.height,
    this.width,
    super.key,
  });

  final Widget child;
  final Color shadowColor;
  final double? height;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      padding: EdgeInsets.all(12),
      // constraints: BoxConstraints(maxHeight: 100),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: shadowColor, offset: Offset(5, 5), blurRadius: 10),
        ],
      ),
      child: child,
    );
  }
}
