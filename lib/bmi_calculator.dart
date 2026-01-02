import 'dart:math';

class BmiCalculator {
  BmiCalculator({required this.height, required this.weight});

  final int height;
  final int weight;

  double bmi = 0;

  double calculateBmi() {
    bmi = weight / pow(height / 100, 2);
    return bmi;
  }

  String getRateing() {
    return 'asdasd';
  }
}
