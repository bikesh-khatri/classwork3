import 'package:classwork3/pages/aoc_page.dart';
import 'package:classwork3/pages/arithmetic_page.dart';
import 'package:classwork3/pages/simple_interest_page.dart';
import 'package:classwork3/pages/student_details_page.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const new({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;
  List<Widget> lstBottomScreen = [
    const AocPage(),
    const ArithmeticPage(),
    const SimpleInterestPage(),
    const StudentDetailsPage(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dashboard"), centerTitle: true),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.circle), label: "AOC"),
          BottomNavigationBarItem(icon: Icon(Icons.add), label: "Airthmetic"),

          BottomNavigationBarItem(icon: Icon(Icons.percent), label: "SI"),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Student Details",
          ),
        ],
        backgroundColor: Colors.amber,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.black,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
      body: lstBottomScreen[_selectedIndex],
    );
  }
}
