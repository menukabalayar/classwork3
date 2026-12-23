import 'package:classwork3/models/airthmetic_model.dart';
import 'package:flutter/material.dart';

class AirthmeticPage extends StatefulWidget {
  const AirthmeticPage({super.key});

  @override
  State<AirthmeticPage> createState() => _AirthmeticPageState();
}

class _AirthmeticPageState extends State<AirthmeticPage> {
  //variable declare
  //controller
  final TextEditingController firstController = TextEditingController();
  final TextEditingController secondController = TextEditingController();
  String? result;

  final _gap = SizedBox(height: 8);

  // Validation

  //Operation or Calculation
  void calculate(String operator) {
    if (!_globalKey.currentState!.validate()) return;

    final first = double.parse(firstController.text.trim());
    final second = double.parse(secondController.text.trim());

    final AirthmeticModel airthmeticModel = AirthmeticModel(
      first: first,
      second: second,
    );

    final answer = airthmeticModel.calculate(operator);

    setState(() {
      if (answer == null) {
        result = operator == '/' ? "Cannot divide by 0" : "Unknown operator";
      } else {
        result = "$answer";
      }
    });
  }

  //global key
  final _globalKey = GlobalKey<FormState>();

  //Controller
  @override
  void dispose() {
    firstController.dispose();
    secondController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _globalKey,
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextFormField(
                controller: firstController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Enter First number",
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value == null || value.trim().isEmpty
                    ? "First field cannot be empty"
                    : null,
              ),
              _gap,
              TextFormField(
                controller: secondController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Enter Second number",
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value == null || value.trim().isEmpty
                    ? "Second field cannot be empty"
                    : null,
              ),
              _gap,
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => calculate('+'),
                  child: const Text("Add"),
                ),
              ),
              _gap,
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => calculate('-'),
                  child: const Text("Subtract"),
                ),
              ),

              _gap,
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => calculate('*'),
                  child: const Text("Multiply"),
                ),
              ),
              _gap,
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => calculate('/'),
                  child: const Text("Divide"),
                ),
              ),
              _gap,
              Text(
                "Result: $result",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
