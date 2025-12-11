import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomTextNumField extends StatelessWidget {
  final String hintText;
   double returnValue;
   final TextEditingController? controller;

   CustomTextNumField({
    Key? key,
    required this.hintText,
    required this.returnValue,
    required this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextField(
      style: TextStyle(color: Theme.of(context).colorScheme.primary,
        fontSize: 16,),
      controller: controller,
      maxLength: 3,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly
      ],
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        hintStyle: TextStyle(
          color: Theme.of(context).colorScheme.primary,
          fontSize: 16,
        ),
        hintText: hintText,
      ),
      onChanged: (value) {
        if(value.isNotEmpty) {
          returnValue = double.parse(value);
        }
        else {
          returnValue = 0;
          
        }
      },
    );
  }
}
