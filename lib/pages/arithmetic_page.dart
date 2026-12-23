import 'package:material_ui/material_ui.dart';

class ArithmeticPage extends StatefulWidget {
  const ArithmeticPage({super.key});

  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController num1Controller = TextEditingController();

  final TextEditingController num2Controller = TextEditingController();

  double? result;

  void calculate(String operation) {
    if (_formKey.currentState!.validate()) {
      double num1 = double.parse(num1Controller.text);
      double num2 = double.parse(num2Controller.text);

      setState(() {
        if (operation == "+") {
          result = num1 + num2;
        } else if (operation == "-") {
          result = num1 - num2;
        } else if (operation == "*") {
          result = num1 * num2;
        } else if (operation == "/") {
          if (num2 == 0) {
            result = null;
          } else {
            result = num1 / num2;
          }
        }
      });
    }
  }

  @override
  void dispose() {
    num1Controller.dispose();
    num2Controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Arithmetic Calculator")),

      body: Padding(
        padding: const EdgeInsets.all(16.0),

        child: Form(
          key: _formKey,

          child: Column(
            children: [
              TextFormField(
                controller: num1Controller,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                decoration: const InputDecoration(
                  labelText: "First Number",
                  hintText: "Enter First Number",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter first number";
                  }

                  if (double.tryParse(value) == null) {
                    return "Please enter a valid number";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: num2Controller,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                decoration: const InputDecoration(
                  labelText: "Second Number",
                  hintText: "Enter Second Number",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter second number";
                  }

                  if (double.tryParse(value) == null) {
                    return "Please enter a valid number";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 25),

              Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () => calculate("+"),
                    child: const Text("Addition (+)"),
                  ),

                  ElevatedButton(
                    onPressed: () => calculate("-"),
                    child: const Text("Subtraction (-)"),
                  ),

                  ElevatedButton(
                    onPressed: () => calculate("*"),
                    child: const Text("Multiplication (*)"),
                  ),

                  ElevatedButton(
                    onPressed: () => calculate("/"),
                    child: const Text("Division (/)"),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              if (result != null)
                Text(
                  "Result: $result",
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

              if (result == null && num2Controller.text == "0")
                const Text(
                  "Cannot divide by zero",
                  style: TextStyle(color: Colors.red, fontSize: 16),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
