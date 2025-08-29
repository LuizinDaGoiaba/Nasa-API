import 'package:flutter/material.dart';
import '../../../domain/entities/sol_weather.dart';

class SolCard extends StatelessWidget {
  final SolWeather sol;
  final VoidCallback onTap;
  const SolCard({super.key, required this.sol, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final date = sol.lastUtc ?? sol.firstUtc;
    final subtitle = [
      if (date != null) 'UTC ${date.toIso8601String().substring(0, 19)}',
      if (sol.tempMin != null && sol.tempMax != null)
        'AT: ${sol.tempMin!.toStringAsFixed(1)}°C – ${sol.tempMax!.toStringAsFixed(1)}°C',
      if (sol.pressureAvg != null) 'PRE: ${sol.pressureAvg!.toStringAsFixed(1)} Pa',
      if (sol.windSpeedAvg != null) 'HWS: ${sol.windSpeedAvg!.toStringAsFixed(1)} m/s',
    ].join('  •  ');

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
      child: ListTile(
        onTap: onTap,
        title: Text('Sol ${sol.sol}', style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle.isEmpty ? 'Sem métricas disponíveis' : subtitle),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
