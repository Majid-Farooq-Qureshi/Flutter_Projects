import 'package:flutter/material.dart';

class Username extends ChangeNotifier {
  String _name = 'Majid';  // Private field

  String get name => _name;  // Public getter

  void setName(String newName) {
    _name = newName;
    notifyListeners();
  }
}
