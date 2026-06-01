import 'package:flutter/material.dart';

class Sensor {
  final String id;
  final String name;
  double value;
  final String unit;
  String state; // OK, WARNING, DANGER

  Sensor({
    required this.id,
    required this.name,
    required this.value,
    required this.unit,
    required this.state,
  });
}

class SensorProvider with ChangeNotifier {
  // Simulasi data awal (Initial State)
  final List<Sensor> _sensors = [
    Sensor(id: 'S1', name: 'Ambient Temp', value: 24.5, unit: '°C', state: 'OK'),
    Sensor(id: 'S2', name: 'Core Heat', value: 30.2, unit: '°C', state: 'OK'),
  ];

  List<Sensor> get sensors => _sensors;

  // Fungsi untuk memperbarui data secara reaktif (Overheat)
  void updateTemperature(String id, double newValue) {
    final index = _sensors.indexWhere((s) => s.id == id);
    if (index != -1) {
      _sensors[index].value = newValue;
      
      // Logika Bisnis: Menentukan Status berdasarkan ambang batas
      if (newValue > 40) {
        _sensors[index].state = 'DANGER';
      } else if (newValue > 30) {
        _sensors[index].state = 'WARNING';
      } else {
        _sensors[index].state = 'OK';
      }
      notifyListeners(); // Memberitahu UI untuk menggambar ulang
    }
  }

  //  Variabel dan Fungsi Kendali Lampu
  bool isLightOn = false;

  void toggleLight() {
    isLightOn = !isLightOn;
    notifyListeners();
  }
}