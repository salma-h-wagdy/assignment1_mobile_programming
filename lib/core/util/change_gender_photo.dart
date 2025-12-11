import 'package:flutter/material.dart';


String changeGenderPhoto(String gender) {
  String imagePath = '';
  if (gender == 'male') {
    imagePath = 'lib/resources/images/male.png';
  } else if (gender == 'female') {
    imagePath = 'lib/resources/images/female.png';
  }
  else{
    imagePath = '';
  }
  return imagePath;
 }
