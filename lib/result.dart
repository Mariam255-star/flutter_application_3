import 'package:flutter/material.dart';
import 'color.dart';

class ResultScreen extends StatelessWidget {
  final double bmi;

  const ResultScreen({super.key, required this.bmi});

  String get resultText {
    if (bmi < 18.5) return "UNDERWEIGHT";
    if (bmi >= 18.5 && bmi < 25) return "NORMAL";
    if (bmi >= 25 && bmi < 30) return "OVERWEIGHT";
    return "OBESE";
  }

  String get message {
    if (bmi < 18.5) return "You are underweight, try to eat more.";
    if (bmi >= 18.5 && bmi < 25) {
      return "Your body weight is absolutely normal, Good job 💪";
    }
    if (bmi >= 25 && bmi < 30) return "You are overweight, try to exercise.";
    return "You are obese, please take care of your health.";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundcolor,
      appBar: AppBar(
        title: Text("Your result", style: TextStyle(color: AppColor.whitecolor)),
        backgroundColor: AppColor.backgroundcolor,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(resultText,
                style: TextStyle(
                    color: Colors.green,
                    fontSize: 20,
                    fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            Text(bmi.toStringAsFixed(1),
                style: TextStyle(
                    color: AppColor.whitecolor,
                    fontSize: 50,
                    fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            Text(message,
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColor.whitecolor, fontSize: 16)),
            SizedBox(height: 40),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.secondcolor,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10))),
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Recalculate",
                  style: TextStyle(
                      color: AppColor.whitecolor,
                      fontSize: 18,
                      fontWeight: FontWeight.w500)),
            )
          ],
        ),
      ),
    );
  }
}
