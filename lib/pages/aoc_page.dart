import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class AocPage extends StatefulWidget {
  const AocPage({super.key});

  @override
  State<AocPage> createState() => _AocPageState();
}

class _AocPageState extends State<AocPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController radiusController = TextEditingController();

  double? area;

  void calculateArea() {
    if (_formKey.currentState!.validate()) {
      double radius = double.parse(radiusController.text);

      setState(() {
        area = 3.14159 * radius * radius;
      });
    }
  }

  @override
  void dispose() {
    radiusController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Area Of Circle")),

      body: Padding(
        padding: const EdgeInsets.all(16.0),

        child: Form(
          key: _formKey,

          child: Column(
            children: [
              TextFormField(
                controller: radiusController,

                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: false,
                ),

                decoration: const InputDecoration(
                  labelText: "Radius",
                  hintText: "Enter Radius",
                  border: OutlineInputBorder(),
                ),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter radius";
                  }

                  double? radius = double.tryParse(value);

                  if (radius == null) {
                    return "Please enter a valid number";
                  }

                  if (radius <= 0) {
                    return "Radius must be greater than zero";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: calculateArea,
                child: const Text("Calculate"),
              ),

              const SizedBox(height: 20),

              if (area != null)
                Text(
                  "Area of Circle: $area",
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
