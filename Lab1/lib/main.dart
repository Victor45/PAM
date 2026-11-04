import 'package:flutter/material.dart';

void main() {
  runApp(const SalaryCalculatorApp());
}

class SalaryCalculatorApp extends StatelessWidget {
  const SalaryCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculator Salariu',
      home: const SalaryCalculatorPage(),
    );
  }
}

class SalaryCalculatorPage extends StatefulWidget {
  const SalaryCalculatorPage({super.key});

  @override
  State<SalaryCalculatorPage> createState() =>
      _SalaryCalculatorPageState();
}

class _SalaryCalculatorPageState extends State<SalaryCalculatorPage> {
  final TextEditingController salaryController = TextEditingController();

  String employeeType = 'Standard';

  double? grossSalary;
  double? tax;
  double? netSalary;
  String? errorMessage;

  double getTaxRate() {
    switch (employeeType) {
      case 'Student':
        return 0.07;
      case 'Other':
        return 0.05;
      default:
        return 0.12;
    }
  }

  void calculateSalary() {
    double? salary = double.tryParse(
      salaryController.text.replaceAll(',', '.'),
    );

    if (salary == null || salary <= 0) {
      setState(() {
        errorMessage = "Introduceti un salariu brut valid";
      });
      return;
    }

    setState(() {
      errorMessage = null;
    });

    double rate = getTaxRate();

    setState(() {
      grossSalary = salary;
      tax = salary * rate;
      netSalary = salary - tax!;
    });
  }

  @override
  void dispose() {
    salaryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculator Salariu'),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Salariu brut',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: salaryController,
              onChanged:(String txt){
                errorMessage = null;
                setState(() { });
              },
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Introduceți salariul brut',
                border: OutlineInputBorder(),
              ),
            ),

            if(errorMessage != null)
              Text(errorMessage!,
                style: TextStyle(
                  color: Colors.red,
                )
              ),

            const SizedBox(height: 25),

            const Text(
              'Tipul angajatului',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            RadioListTile<String>(
              title: const Text('Angajat standard - 12%'),
              value: 'Standard',
              groupValue: employeeType,
              onChanged: (value) {
                setState(() {
                  employeeType = value!;
                });
              },
            ),

            RadioListTile<String>(
              title: const Text('Student - 7%'),
              value: 'Student',
              groupValue: employeeType,
              onChanged: (value) {
                setState(() {
                  employeeType = value!;
                });
              },
            ),

            RadioListTile<String>(
              title: const Text('Alta categorie - 5%'),
              value: 'Other',
              groupValue: employeeType,
              onChanged: (value) {
                setState(() {
                  employeeType = value!;
                });
              },
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              height: 50,

              child: ElevatedButton(
                onPressed: calculateSalary,

                child: const Text(
                  'CALCULEAZĂ',
                  style: TextStyle(fontSize: 17),
                ),
              ),
            ),

            const SizedBox(height: 30),

            if (netSalary != null)
              Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Salariu brut: ${grossSalary!.toStringAsFixed(2)} MDL',
                      style: const TextStyle(fontSize: 17),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      'Impozit: ${tax!.toStringAsFixed(2)} MDL',
                      style: const TextStyle(fontSize: 17),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      'Salariu net: ${netSalary!.toStringAsFixed(2)} MDL',
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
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