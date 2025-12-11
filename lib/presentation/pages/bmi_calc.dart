import 'package:flutter/material.dart';
import '../widgets/custom_form.dart';


class BmiCalc extends StatefulWidget {
  const BmiCalc({super.key});

  @override
  State<BmiCalc> createState() => _BmiCalcState();
}

class _BmiCalcState extends State<BmiCalc> {
  final GlobalKey<CustomFormState> _formKey = GlobalKey<CustomFormState>();
  


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BMI Calculator'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              setState(() {
               _formKey.currentState?.resetForm();
              });
            },
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(2.0),
          child: CustomForm(key: _formKey),
        ),
        
      ),
    );
  }
}
