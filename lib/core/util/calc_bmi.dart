import 'package:flutter/material.dart';

(double, String) calcBMI(double weight, double height) {
  if (height == 0) {
    throw Exception("Height cannot be zero");
  }
  // kg / m^2
  double BMI = weight / ((height / 100) * (height / 100));
  // bmi categorization from the net:Less than 15 	Very severely underweight
// Between 15 and 16 	Severely underweight
// Between 16 and 18.5 	Underweight
// Between 18.5 and 25 	Normal (healthy weight)
// Between 25 and 30 	Overweight
// Between 30 and 35 	Moderately obese
// Between 35 and 40 	Severely obese
// Over 40 	Very severely obese
  String category;
  if (BMI < 16) {
    category = "severely underweight";
  } else if (BMI >= 16 &&BMI < 18.5) {
    category = "underweight";
  } else if (BMI < 25 && BMI >= 18.5) {
    category = "normal (healthy weight)";
  } else if (BMI < 30 && BMI >= 25) {
    category = "overweight";
  } else if (BMI < 40 && BMI >= 30) {
    category = "severely obese";
  } else {
    category = "very severely obese";
  }
  return (BMI, category);
}
