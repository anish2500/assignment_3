import 'package:assignment_3/common/my_snackbar.dart';
import 'package:assignment_3/widgets/my_textformfield.dart';
import 'package:assignment_3/screens/dashboard_screens.dart';
import 'package:flutter/material.dart';

class ArithmeticScreens extends StatefulWidget {
  const ArithmeticScreens({super.key});

  @override
  State<ArithmeticScreens> createState() => _ArithmeticScreensState();
}

class _ArithmeticScreensState extends State<ArithmeticScreens> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController firstController = TextEditingController();
  final TextEditingController secondController = TextEditingController();

  double result = 0;

  void _calculate(String operation) {
    if (_formKey.currentState!.validate()) {
      double first = double.parse(firstController.text.trim());
      double second = double.parse(secondController.text.trim());

      setState(() {
        switch (operation) {
          case "add":
            result = first + second;
            break;
          case "subtract":
            result = first - second;
            break;
          case "multiply":
            result = first * second;
            break;
          case "divide":
            if (second != 0) {
              result = first / second;
            } else {
              showMySnackBar(
                context: context,
                message: "Cannot divide by zero",
                color: Colors.red,
              );
              result = 0;
            }
            break;
        }
      });

      showMySnackBar(
        context: context,
        message: "$operation operation done successfully",
      );
    } else {
      showMySnackBar(
        context: context,
        message: "Please fill all fields",
        color: Colors.red,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Arithmetic Operations"),
        backgroundColor: Colors.blueGrey,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const Text("Enter Numbers", style: TextStyle(fontSize: 20)),
              const SizedBox(height: 12),

              /// FIRST NUMBER
              MyTextformfield(
                labelText: "First Number",
                controller: firstController,
                hintText: "e.g. 10",
                errorMessage: "Please enter first number",
              ),
              const SizedBox(height: 12),

              /// SECOND NUMBER
              MyTextformfield(
                labelText: "Second Number",
                controller: secondController,
                hintText: "e.g. 5",
                errorMessage: "Please enter second number",
              ),
              const SizedBox(height: 20),

              /// OPERATION BUTTONS
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => _calculate("add"),
                      child: const Text("Add"),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => _calculate("subtract"),
                      child: const Text("Subtract"),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => _calculate("multiply"),
                      child: const Text("Multiply"),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => _calculate("divide"),
                      child: const Text("Divide"),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              Text("Result: $result", style: const TextStyle(fontSize: 18)),

              const SizedBox(height: 20),

              /// DASHBOARD BUTTON
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    showMySnackBar(
                      context: context,
                      message: "Opening Dashboard...",
                    );
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const DashboardScreens(),
                      ),
                    );
                  },
                  child: const Text(
                    "Dashboard",
                    style: TextStyle(fontSize: 16),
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
