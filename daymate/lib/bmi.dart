import 'package:daymate/drawer.dart';
import 'package:flutter/material.dart';

class BMICalculatorPage extends StatefulWidget {
  const BMICalculatorPage({super.key});

  static double? latestBMI;

  @override
  State<BMICalculatorPage> createState() => _BMICalculatorPageState();
}

class _BMICalculatorPageState extends State<BMICalculatorPage> {
  final TextEditingController heightController = TextEditingController();
  final TextEditingController weightController = TextEditingController();

  double? bmi;
  String resultText = "";
  Color resultColor = Colors.transparent;

  void calculateBMI() {
    final double? height = double.tryParse(heightController.text);
    final double? weight = double.tryParse(weightController.text);

    if (height == null || weight == null || height <= 0 || weight <= 0) {
      setState(() {
        bmi = null;
        resultText = "Please enter valid values!";
        resultColor = Colors.red;
      });
      return;
    }

    final double heightInMeters = height / 100;
    final double calculatedBMI = weight / (heightInMeters * heightInMeters);

    BMICalculatorPage.latestBMI = calculatedBMI;

    setState(() {
      bmi = calculatedBMI;
      if (bmi! < 18.5) {
        resultText = "Underweight 😕";
        resultColor = Colors.orangeAccent;
      } else if (bmi! >= 18.5 && bmi! < 24.9) {
        resultText = "Normal 😊";
        resultColor = Colors.green;
      } else if (bmi! >= 25 && bmi! < 29.9) {
        resultText = "Overweight 😐";
        resultColor = Colors.yellow[700]!;
      } else {
        resultText = "Obese 😟";
        resultColor = Colors.redAccent;
      }
    });
  }

  void resetFields() {
    heightController.clear();
    weightController.clear();
    setState(() {
      bmi = null;
      resultText = "";
      resultColor = Colors.transparent;
    });
    // also clear latestBMI if you want:
    BMICalculatorPage.latestBMI = null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Body Balance Check 💪"),
        backgroundColor: const Color.fromARGB(255, 176, 119, 135),
        centerTitle: true,
      ),
      drawer: AppDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 50),
            TextField(
              controller: heightController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Height (cm)",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                prefixIcon: const Icon(Icons.height),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: weightController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Weight (kg)",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                prefixIcon: const Icon(Icons.monitor_weight),
              ),
            ),
            const SizedBox(height: 25),
            Row(
              children: [
                ElevatedButton(
                  onPressed: calculateBMI,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 109, 47, 65),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 15,
                    ),
                  ),
                  child: const Text(
                    "Calculate BMI",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: resetFields,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 109, 47, 65),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 15,
                    ),
                  ),
                  child: const Text(
                    "Reset",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            if (bmi != null)
              Column(
                children: [
                  Text(
                    "Your BMI: ${bmi!.toStringAsFixed(1)}",
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    resultText,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: resultColor,
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
