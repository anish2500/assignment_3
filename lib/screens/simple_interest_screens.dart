import 'package:assignment_3/common/my_snackbar.dart';
import 'package:assignment_3/widgets/my_textformfield.dart';
import 'package:assignment_3/screens/dashboard_screens.dart';
import 'package:flutter/material.dart';

class SimpleInterestScreens extends StatefulWidget {
  const SimpleInterestScreens({super.key});

  @override
  State<SimpleInterestScreens> createState() => _SimpleInterestScreensState();
}

class _SimpleInterestScreensState extends State<SimpleInterestScreens> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController principleController = TextEditingController();
  final TextEditingController rateController = TextEditingController();
  final TextEditingController timeController = TextEditingController();

  double simpleInterest = 0.0;

  @override
  void dispose() {
    principleController.dispose();
    rateController.dispose();
    timeController.dispose();
    super.dispose();
  }

  void _calculate() {
    if (_formKey.currentState!.validate()) {
      final int principle = int.parse(principleController.text.trim());
      final int rate = int.parse(rateController.text.trim());
      final int time = int.parse(timeController.text.trim());

      setState(() {
        simpleInterest = (principle * rate * time) / 100;
      });

      showMySnackBar(
        context: context,
        message: "Calculation done successfully!",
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
        title: const Text("Simple Interest Calculator"),
        backgroundColor: Colors.blueGrey,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                "Simple Interest",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 12),

              /// PRINCIPLE
              MyTextformfield(
                labelText: "Enter Principle",
                controller: principleController,
                hintText: "e.g. 1000000",
                errorMessage: "Please enter principle",
              ),

              const SizedBox(height: 8),

              /// RATE
              MyTextformfield(
                labelText: "Enter Interest Rate (%)",
                controller: rateController,
                hintText: "e.g. 3",
                errorMessage: "Please enter interest rate",
              ),

              const SizedBox(height: 8),

              /// TIME
              MyTextformfield(
                labelText: "Enter Years",
                controller: timeController,
                hintText: "e.g. 2",
                errorMessage: "Please enter time in years",
              ),

              const SizedBox(height: 12),

              /// CALCULATE BUTTON
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _calculate,
                  child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Text("Calculate", style: TextStyle(fontSize: 16)),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              /// RESULT
              Text(
                "Result is : ${simpleInterest.toStringAsFixed(2)}",
                style: const TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 16),

              /// DASHBOARD BUTTON
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    showMySnackBar(
                      context: context,
                      message: "Returning to Dashboard",
                    );

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const DashboardScreens(),
                      ),
                    );
                  },
                  child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Text("Dashboard", style: TextStyle(fontSize: 16)),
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
