import 'package:material_ui/material_ui.dart';

class SimpleInterestPage extends StatefulWidget {
  const SimpleInterestPage({super.key});

  @override
  State<SimpleInterestPage> createState() => _SimpleInterestPageState();
}

class _SimpleInterestPageState extends State<SimpleInterestPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController principalController = TextEditingController();

  final TextEditingController rateController = TextEditingController();

  final TextEditingController timeController = TextEditingController();

  double? simpleInterest;

  void calculateSI() {
    if (_formKey.currentState!.validate()) {
      double principal = double.parse(principalController.text);
      double rate = double.parse(rateController.text);
      double time = double.parse(timeController.text);

      setState(() {
        simpleInterest = (principal * rate * time) / 100;
      });
    }
  }

  @override
  void dispose() {
    principalController.dispose();
    rateController.dispose();
    timeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Simple Interest")),

      body: Padding(
        padding: const EdgeInsets.all(16.0),

        child: Form(
          key: _formKey,

          child: Column(
            children: [
              TextFormField(
                controller: principalController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: false,
                ),
                decoration: const InputDecoration(
                  labelText: "Principal",
                  hintText: "Enter Principal Amount",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter principal";
                  }

                  double? principal = double.tryParse(value);

                  if (principal == null) {
                    return "Please enter a valid number";
                  }

                  if (principal <= 0) {
                    return "Principal must be greater than zero";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: rateController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: false,
                ),
                decoration: const InputDecoration(
                  labelText: "Rate",
                  hintText: "Enter Rate of Interest",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter rate";
                  }

                  double? rate = double.tryParse(value);

                  if (rate == null) {
                    return "Please enter a valid number";
                  }

                  if (rate <= 0) {
                    return "Rate must be greater than zero";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: timeController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: false,
                ),
                decoration: const InputDecoration(
                  labelText: "Time",
                  hintText: "Enter Time in Years",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter time";
                  }

                  double? time = double.tryParse(value);

                  if (time == null) {
                    return "Please enter a valid number";
                  }

                  if (time <= 0) {
                    return "Time must be greater than zero";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: calculateSI,
                child: const Text("Calculate"),
              ),

              const SizedBox(height: 20),

              if (simpleInterest != null)
                Text(
                  "Simple Interest: ${simpleInterest!.toStringAsFixed(2)}",
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
