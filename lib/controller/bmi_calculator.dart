import 'dart:math';

import 'package:flutter/material.dart';

class BmiCalculator {
  BmiCalculator({required this.height, required this.weight});

  final int height;
  final int weight;

  double bmi = 0;
  //calculate bmi

  double calculateBmi() {
    bmi = weight / pow(height / 100, 2);

    return bmi;
  }

  // get rating

  String getRating() {
    if (bmi > 25) {
      return 'Overweight';
    } else if (bmi > 18) {
      return 'Normal';
    } else {
      return 'Underweight';
    }
  }

  Color getColor() {
    if (bmi > 25 || bmi < 18) {
      return Colors.red;
    } else {
      return Colors.green;
    }
  }

  String getSuggestion() {
    if (bmi > 25) {
      return 'You are slightly overweight, regular exercise is recommended.';
    } else if (bmi > 18) {
      return 'You have a normal bodyweight. Great job!';
    } else {
      return 'You are under the normal bodyweight, consider a balance diet.';
    }
  }

  //get suggestion
}
