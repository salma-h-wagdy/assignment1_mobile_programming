import 'package:flutter/material.dart';
import '../widgets/custom_dropdown.dart';
import '../widgets/custom_text_num_field.dart';
import '../../core/util/calc_bmi.dart';
import '../../core/util/change_gender_photo.dart';
import '../themes/theme.dart';

class CustomForm extends StatefulWidget {
  const CustomForm({super.key});

  @override
  State<CustomForm> createState() => CustomFormState();
}

class CustomFormState extends State<CustomForm> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController heightController = TextEditingController();
  final TextEditingController weightController = TextEditingController();

  double height = 0;
  double weight = 0;
  double bmi = 0;
  String category = '';
  String? genderImagePath;



  void resetForm() {
    setState(() {
      heightController.text = '';
      weightController.text = '';
      height = 0;
      weight = 0;
      bmi = 0;
      category = '';
      genderImagePath = null;
    });
  }

  void changeGender(String gender) {
    String? imagePath = changeGenderPhoto(gender.toLowerCase());
    setState(() {
      genderImagePath = imagePath;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          // mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // Expanded(
            // child:
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              // padding: const EdgeInsets.all(16.0),
              children: [
                // const SizedBox(height: 80),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const SizedBox(height: 30),
                      Row(
                        children: [
                          SizedBox(width: 20, height: 20),

                          const Text('Select your gender:'),
                          const SizedBox(width: 15),

                          // Expanded(
                          // child:
                          CustomDropdownFilter(
                            items: ['Male', 'Female', 'prefer not to say'],
                            hint: 'Select Gender',
                            onChanged: (value) => changeGender(value),
                          ),
                        ],
                      ),

                      // ),
                      const SizedBox(height: 20),

                      Row(
                        children: [
                          const SizedBox(width: 20, height: 20),

                          const Text('Enter your height in cm:'),
                          SizedBox(width: 12),
                          Expanded(
                            child: CustomTextNumField(
                              hintText: 'height (cm)',
                              returnValue: height,
                              controller: heightController,
                            ),
                          ),
                          const SizedBox(width: 10),
                        ],
                      ),
                      // ),
                      const SizedBox(height: 20),

                      Row(
                        children: [
                          const SizedBox(width: 20, height: 20),
                          const Text('Enter your weight in kg:'),
                          SizedBox(width: 12),
                          Expanded(
                            child: CustomTextNumField(
                              hintText: 'weight (kg)',
                              returnValue: weight,
                              controller: weightController,
                            ),
                          ),
                          const SizedBox(width: 10),
                        ],
                      ),

                      // ),
                      const SizedBox(height: 50),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(width: 100),
                          ElevatedButton(
                            onPressed: () {
                              final hText = heightController.text.trim();
                              final wText = weightController.text.trim();
                              final h = double.tryParse(hText);
                              final w = double.tryParse(wText);

                              if (h == null || w == null || h <= 0 || w <= 0) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Please enter valid positive numbers for height and weight',
                                    ),
                                  ),
                                );
                                return;
                              }
                              setState(() {
                                final result = calcBMI(w, h);
                                bmi = result.$1;
                                category = result.$2;
                              });
                            },
                            child: const Text('Calculate BMI'),
                          ),
                        ],
                      ),
                     
                    ],
                  ),
                ),
                // const SizedBox(height: 20),
                const SizedBox(height: 20),
                Container(
                  alignment: Alignment.topCenter,
                  child: Column(
                    // mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      const SizedBox(height: 30),
                      SizedBox(
                        width: 100,
                        height: 165,
                        child:
                            (genderImagePath != null &&
                                genderImagePath!.isNotEmpty)
                            ? Image.asset(genderImagePath!, fit: BoxFit.cover)
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 50),
            Center(
              child: Container(
                padding: const EdgeInsets.all(12),
                constraints: const BoxConstraints(minWidth: 180, maxWidth: 320),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8),
                  color: Theme.of(context).colorScheme.inversePrimary,
                ),
                alignment: Alignment.center,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: bmi > 0
                      ? [
                          Text(
                            'BMI: ${bmi.toStringAsFixed(1)}',
                            textAlign: TextAlign.center,
                            style:  TextStyle(fontSize: 16, color: Colors.black),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            category,
                            textAlign: TextAlign.center,
                            style:  TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: Colors.black,
                            ),
                          ),
                        ]
                      : [ Text('Enter height and weight to calculate BMI', textAlign: TextAlign.center, style: TextStyle(fontSize: 16, color:Colors.black,),)],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
