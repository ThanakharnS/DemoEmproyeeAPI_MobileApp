import 'package:flutter/material.dart';

class EmployeeProvider with ChangeNotifier {
  List<String> employees = ["John", "Jane", "Bob"];

  void addEmployee(String name) {
    employees.add(name);
    notifyListeners();
  }
}