import 'package:classwork3/models/simple_interest_model.dart';
import 'package:flutter/material.dart';

class SimpleInterestPage extends StatefulWidget {
  const SimpleInterestPage({super.key});

  @override
  State<SimpleInterestPage> createState() => _SimpleInterestPageState();
}

class _SimpleInterestPageState extends State<SimpleInterestPage> {
  final TextEditingController principalcontroller = TextEditingController();
  final TextEditingController timecontroller = TextEditingController();
  final TextEditingController ratecontroller = TextEditingController();
  double result = 0;
  void calculate() {
    if (!_globalKey.currentState!.validate()) return;
    final principal = double.parse(principalcontroller.text.trim());
    final time = double.parse(timecontroller.text.trim());
    final rate = double.parse(ratecontroller.text.trim());
    SimpleInterest simpleInterest = SimpleInterest(
      principal: principal,
      rate: rate,
      time: time,
    );
    final answer = simpleInterest.calculate();
    setState(() {
      result = answer;
    });
  }

  final _gap = SizedBox(height: 8);

  // key
  final _globalKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _globalKey,
        child: Padding(
          padding: .all(8),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Text(
                  "Simple Interest Calculator",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                MyInterestWidget(
                  controller: principalcontroller,
                  errorMessage: "Empty principal field",
                  labelText: "Enter principal",
                ),
                SizedBox(height: 8),
                _gap,
                MyInterestWidget(
                  controller: timecontroller,
                  errorMessage: "Empty time field",
                  labelText: "Enter time",
                ),
                SizedBox(height: 8),
                _gap,
                MyInterestWidget(
                  controller: ratecontroller,
                  errorMessage: "Empty rate field",
                  labelText: "Enter rate",
                ),
                SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: calculate,
                    child: Text("Calculate"),
                  ),
                ),
                _gap,
                Text(
                  "Result : $result",
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class MyInterestWidget extends StatelessWidget {
  const MyInterestWidget({
    super.key,
    required this.controller,
    required this.errorMessage,
    required this.labelText,
  });

  final TextEditingController controller;
  final String errorMessage;
  final String labelText;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: labelText,
        border: OutlineInputBorder(),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return errorMessage;
        }

        return null;
      },
    );
  }
}
