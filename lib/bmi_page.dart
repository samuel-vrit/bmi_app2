import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class BmiPage extends StatefulWidget {
  const BmiPage({super.key});

  @override
  State<BmiPage> createState() => _BmiPageState();
}

class _BmiPageState extends State<BmiPage> {
  int age = 20;
  double weight = 50;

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
              Expanded(
                flex: 2,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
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
              Expanded(
                flex: 3,
                child: ShadowContainer(
                  shadowColor: Colors.teal,
                  // height: 300,
                  // height: ,
                  child: Column(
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
                      SizedBox(height: 10),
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
                      SizedBox(height: 20),
                      Container(
                        height: 110,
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
                            childDelegate: ListWheelChildBuilderDelegate(
                              childCount: 100,
                              builder: (context, index) {
                                return RotatedBox(
                                  quarterTurns: 3,
                                  child: Center(
                                    child: Text(
                                      index.toString(),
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
              Expanded(
                flex: 2,
                child: ShadowContainer(
                  width: double.infinity,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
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
              Container(
                width: double.infinity,
                height: 90,
                decoration: BoxDecoration(
                  color: Color(0xff586EE6),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Text(
                    'Calculate',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 32,
                    ),
                  ),
                ),
              ),
            ],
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
