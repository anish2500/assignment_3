import 'package:assignment_3/common/my_snackbar.dart';
import 'package:assignment_3/widgets/my_textformfield.dart';
import 'package:flutter/material.dart';

class CircleScreens extends StatefulWidget {
  const CircleScreens({super.key});

  @override
  State<CircleScreens> createState() => _CircleScreensState();
}

class _CircleScreensState extends State<CircleScreens> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController radiusController = TextEditingController();

  double result = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Assignment 2"),
        backgroundColor: Colors.blueGrey,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const Text("Area of Circle", style: TextStyle(fontSize: 20)),

              const SizedBox(height: 12),

              /// RADIUS FIELD
              MyTextformfield(
                labelText: "Radius",
                controller: radiusController,
                hintText: "e.g. 5",
                errorMessage: "Please enter radius",
              ),

              const SizedBox(height: 20),

              /// CALCULATE BUTTON (normal ElevatedButton)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      final int radius =
                          int.parse(radiusController.text.trim());

                      setState(() {
                        result = radius * radius * 3.14;
                      });

                      showMySnackBar(
                        context: context,
                        message: "Area calculated successfully!",
                      );
                    } else {
                      showMySnackBar(
                        context: context,
                        message: "Please enter radius",
                        color: Colors.red,
                      );
                    }
                  },
                  child: const Text(
                    "Calculate",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Text(
                "Area of Circle: $result",
                style: const TextStyle(fontSize: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
