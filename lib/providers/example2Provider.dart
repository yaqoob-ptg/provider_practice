import 'package:flutter/widgets.dart';

class Example2provider with ChangeNotifier {
  List<int> _favList = [];

  List<int> get favList => _favList;

  addItem(item) {
    _favList.add(item);
    notifyListeners();
  }

  removeItem(item) {
    _favList.remove(item);
    notifyListeners();
  }
}
