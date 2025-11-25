import 'package:assignment_3/common/my_snackbar.dart';
import 'package:assignment_3/widgets/my_textformfield.dart';
import 'package:flutter/material.dart';

class PalindromeScreens extends StatefulWidget {
  const PalindromeScreens({super.key});

  @override
  State<PalindromeScreens> createState() => _PalindromeScreensState();
}

class _PalindromeScreensState extends State<PalindromeScreens> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController numberController = TextEditingController();

  String result = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Palindrome Checker"),
        backgroundColor: Colors.blueGrey,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const Text(
                "Check if Number is Palindrome",
                style: TextStyle(fontSize: 20),
              ),

              const SizedBox(height: 12),

              /// NUMBER INPUT FIELD
              MyTextformfield(
                labelText: "Enter Number",
                controller: numberController,
                hintText: "e.g. 121",
                errorMessage: "Please enter a number",
              ),

              const SizedBox(height: 20),

              /// CHECK BUTTON (normal ElevatedButton)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      final int number =
                          int.parse(numberController.text.trim());

                      int temp = number;
                      int reversed = 0;

                      while (temp > 0) {
                        int digit = temp % 10;
                        reversed = reversed * 10 + digit;
                        temp ~/= 10;
                      }

                      setState(() {
                        if (reversed == number) {
                          result = "$number is a Palindrome";
                        } else {
                          result = "$number is NOT a Palindrome";
                        }
                      });

                      showMySnackBar(
                        context: context,
                        message: "Palindrome check complete",
                      );
                    } else {
                      showMySnackBar(
                        context: context,
                        message: "Enter a valid number first",
                        color: Colors.red,
                      );
                    }
                  },
                  child: const Text(
                    "CHECK",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              Text(
                result,
                style: const TextStyle(fontSize: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
