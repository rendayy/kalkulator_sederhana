import 'package:flutter/material.dart';

class CalculatorProvider extends ChangeNotifier {
  double hasil = 0;

  void tambah(double a, double b) {
    hasil = a + b;
    notifyListeners();
  }

  void kurang(double a, double b) {
    hasil = a - b;
    notifyListeners();
  }

  void kali(double a, double b) {
    hasil = a * b;
    notifyListeners();
  }

  void bagi(double a, double b) {
    hasil = a / b;
    notifyListeners();
  }
}
