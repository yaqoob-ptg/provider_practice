import 'package:flutter/material.dart';

class CountProvider with ChangeNotifier {
  int _count = 150;

  int get count => _count;

  setcount() {
    _count++;
    notifyListeners();
  }
}
