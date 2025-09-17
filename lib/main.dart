import 'package:flutter/material.dart';
import 'employee_detail_screen.dart';
import 'employee_result_screen.dart';

void main() {
  runApp(MaterialApp(
    title: "Employee details",
    initialRoute: '/',
    routes: {
      '/': (context) => EmployeeDetailScreen(),
      '/result': (context) => EmployeeResultScreen(),
    },
  ));
}
