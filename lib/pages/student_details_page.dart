import 'package:material_ui/material_ui.dart';

class StudentDetailsPage extends StatefulWidget {
  const StudentDetailsPage({super.key});

  @override
  State<StudentDetailsPage> createState() => _StudentDetailsPageState();
}

class _StudentDetailsPageState extends State<StudentDetailsPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  String? department;
  String? semester;

  String? submittedName;
  String? submittedEmail;
  String? submittedDepartment;
  String? submittedSemester;

  void submitDetails() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        submittedName = nameController.text;
        submittedEmail = emailController.text;
        submittedDepartment = department;
        submittedSemester = semester;
      });
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Student Details")),

      body: Padding(
        padding: const EdgeInsets.all(16.0),

        child: SingleChildScrollView(
          child: Form(
            key: _formKey,

            child: Column(
              children: [
                // Name
                TextFormField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: "Full Name",
                    hintText: "Enter your name",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your name";
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 20),

                // Email
                TextFormField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: "Email",
                    hintText: "Enter your email",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your email";
                    }

                    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(value)) {
                      return "Please enter a valid email";
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 20),

                // Department
                DropdownButtonFormField<String>(
                  value: department,
                  decoration: const InputDecoration(
                    labelText: "Department",
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: "Computing",
                      child: Text("Computing"),
                    ),
                    DropdownMenuItem(
                      value: "Business",
                      child: Text("Business"),
                    ),
                    DropdownMenuItem(
                      value: "Management",
                      child: Text("Management"),
                    ),
                    DropdownMenuItem(
                      value: "Engineering",
                      child: Text("Engineering"),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() {
                      department = value;
                    });
                  },
                  validator: (value) {
                    if (value == null) {
                      return "Please select department";
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 20),

                // Semester
                DropdownButtonFormField<String>(
                  value: semester,
                  decoration: const InputDecoration(
                    labelText: "Semester",
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: "1st Semester",
                      child: Text("1st Semester"),
                    ),
                    DropdownMenuItem(
                      value: "2nd Semester",
                      child: Text("2nd Semester"),
                    ),
                    DropdownMenuItem(
                      value: "3rd Semester",
                      child: Text("3rd Semester"),
                    ),
                    DropdownMenuItem(
                      value: "4th Semester",
                      child: Text("4th Semester"),
                    ),
                    DropdownMenuItem(
                      value: "5th Semester",
                      child: Text("5th Semester"),
                    ),
                    DropdownMenuItem(
                      value: "6th Semester",
                      child: Text("6th Semester"),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() {
                      semester = value;
                    });
                  },
                  validator: (value) {
                    if (value == null) {
                      return "Please select semester";
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 25),

                // Submit Button
                ElevatedButton(
                  onPressed: submitDetails,
                  child: const Text("Submit"),
                ),

                const SizedBox(height: 25),

                // Display Submitted Details
                if (submittedName != null)
                  Card(
                    elevation: 4,
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Submitted Student Details",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Text("Name: $submittedName"),
                          const SizedBox(height: 10),

                          Text("Email: $submittedEmail"),
                          const SizedBox(height: 10),

                          Text("Department: $submittedDepartment"),
                          const SizedBox(height: 10),

                          Text("Semester: $submittedSemester"),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
