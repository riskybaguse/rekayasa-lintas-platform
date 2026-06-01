import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/sensor_provider.dart';
import '../shared/theme.dart';

class ControlCard extends StatelessWidget {
  const ControlCard({super.key});

  @override
  Widget build(BuildContext context) {
    // Pantau status lampu dari Provider
    final isLightOn = context.watch<SensorProvider>().isLightOn;

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: ListTile(
        leading: Icon(
          Icons.lightbulb,
          size: 40,
          // Warnanya berubah tech-warning jika ON, abu-abu jika OFF
          color: isLightOn ? AppColors.warning : Colors.grey.shade400,
        ),
        title: const Text(
          'Smart Light',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        subtitle: Text(
          isLightOn ? 'Status: ON' : 'Status: OFF',
          style: TextStyle(color: isLightOn ? AppColors.warning : Colors.grey),
        ),
        trailing: Switch(
          value: isLightOn,
          activeColor: AppColors.warning,
          onChanged: (value) {
            // Panggil fungsi toggle saat switch ditekan
            context.read<SensorProvider>().toggleLight();
          },
        ),
      ),
    );
  }
}