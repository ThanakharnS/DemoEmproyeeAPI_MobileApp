import 'package:flutter/material.dart';

class DepartmentProvider with ChangeNotifier {
  List<String> departments = ["HR", "Finance", "IT"];

  void addDepartment(String name) {
    departments.add(name);
    notifyListeners();
  }
}