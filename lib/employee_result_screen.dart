import 'package:flutter/material.dart';
import 'employee_data_model.dart';

class EmployeeResultScreen extends StatelessWidget {
  const EmployeeResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // receive data from previous screen
    final employee = ModalRoute.of(context)!.settings.arguments as Employee;

    // calculations
    double grossSalary = employee.basicSalary + employee.allowances;
    double netSalary = grossSalary - employee.deductions;

    return Scaffold(
      appBar: AppBar(
        title: Text("Employee Result Screen"),
        backgroundColor: Colors.amberAccent,
      ),
      body: Container(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Card(
              elevation: 4,
              margin: EdgeInsets.all(10),
              child: ListTile(
                leading:Icon(Icons.person),
                title: Text("Employee Name: ${employee.name}"),
                subtitle: Text("Employee ID: ${employee.id}"),
                
              ),
            ),
            Card(
              elevation: 4,
              margin: EdgeInsets.all(10),
              child: ListTile(
                leading: Icon(Icons.money),
                title: Text("Basic Salary: ${employee.basicSalary}"),
                subtitle: Text("Allowances: ${employee.allowances}, Deductions: ${employee.deductions}"),
              ),
            ),
            Card(
              elevation: 4,
              margin: EdgeInsets.all(10),
              child: ListTile(
                leading:Icon(Icons.calculate),
                title: Text("Gross Salary: $grossSalary"),
                subtitle: Text("Net Salary: $netSalary"),
              ),
            ),
            Card(
              elevation: 4,
              margin:  EdgeInsets.all(10),
              child: ListTile(
                leading:  Icon(Icons.warning, color: Colors.red),
                title: (netSalary < employee.basicSalary) ? Text("High deductions detected!",
                        style: TextStyle(color: Colors.red),
                        
                      ) : Text("Payroll calculated successfully",
                             style: TextStyle(color: Colors.green),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
