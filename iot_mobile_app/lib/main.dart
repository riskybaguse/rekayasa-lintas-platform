import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/sensor_provider.dart';
import 'shared/theme.dart';
import 'widgets/status_card.dart';
import 'widgets/control_card.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => SensorProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sensorProvider = context.watch<SensorProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("SENSOR MONITORING"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          ...sensorProvider.sensors.map((s) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: StatusCard(
                  label: s.name,
                  value: s.value,
                  unit: s.unit,
                  status: s.state,
                ),
              )),
          const SizedBox(height: 10),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.danger,
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            onPressed: () {
              // Simulasi Overheat merubah nilai Sensor S1 menjadi 45.0
              context.read<SensorProvider>().updateTemperature('S1', 45.0);
            },
            child: const Text("SIMULASI OVERHEAT (S1)", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 30),
          const Divider(),
          const SizedBox(height: 10),
          const Text("SMART HOME CONTROLLER", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey)),
          const SizedBox(height: 10),
          // Widget Kendali Lampu dari Tugas Praktikum Modul 5
          const ControlCard(),
        ],
      ),
    );
  }
}