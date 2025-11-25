import 'package:assignment_3/common/my_snackbar.dart';
import 'package:assignment_3/screens/arithmetic_screens.dart';
import 'package:assignment_3/screens/circle_screens.dart';
import 'package:assignment_3/screens/palindrome_screens.dart';
import 'package:assignment_3/screens/simple_interest_screens.dart';
import 'package:flutter/material.dart';

class DashboardScreens extends StatelessWidget {
  const DashboardScreens({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Assignment 2"),
        backgroundColor: Colors.blueGrey,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  showMySnackBar(
                    context: context,
                    message: "Opening Arithmetic...",
                  );
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ArithmeticScreens(),
                    ),
                  );
                },
                child: const Text("Arithmetic", style: TextStyle(fontSize: 16)),
              ),
            ),

            const SizedBox(height: 8),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  showMySnackBar(
                    context: context,
                    message: "Opening Simple Interest...",
                  );
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SimpleInterestScreens(),
                    ),
                  );
                },
                child:
                    const Text("Simple Interest", style: TextStyle(fontSize: 16)),
              ),
            ),

            const SizedBox(height: 8),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  showMySnackBar(
                    context: context,
                    message: "Opening Area of Circle...",
                  );
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CircleScreens(),
                    ),
                  );
                },
                child:
                    const Text("Area of Circle", style: TextStyle(fontSize: 16)),
              ),
            ),

            const SizedBox(height: 8),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  showMySnackBar(
                    context: context,
                    message: "Opening Palindrome...",
                  );
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const PalindromeScreens(),
                    ),
                  );
                },
                child:
                    const Text("Palindrome", style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
