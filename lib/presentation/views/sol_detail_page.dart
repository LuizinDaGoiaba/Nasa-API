import 'package:flutter/material.dart';
import '../../domain/entities/sol_weather.dart';
import 'widgets/wind_rose.dart';

class SolDetailPage extends StatelessWidget {
  final SolWeather sol;
  const SolDetailPage({super.key, required this.sol});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Sol ${sol.sol}')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Text('Período: '
                '${sol.firstUtc?.toIso8601String() ?? "?"}  →  '
                '${sol.lastUtc?.toIso8601String() ?? "?"}'),
            const SizedBox(height: 12),
            Wrap(spacing: 12, runSpacing: 12, children: [
              _metric('AT min', sol.tempMin, '°C'),
              _metric('AT max', sol.tempMax, '°C'),
              _metric('HWS avg', sol.windSpeedAvg, 'm/s'),
              _metric('PRE avg', sol.pressureAvg, 'Pa'),
            ]),
            const SizedBox(height: 24),
            Text('Rosa dos ventos', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(16),
                boxShadow: [BoxShadow(blurRadius: 8, color: Colors.black12)],
              ),
              child: WindRose(frequencies: sol.windDirFrequencies),
            ),
          ],
        ),
      ),
    );
  }

  Widget _metric(String label, num? value, String unit) {
    final txt = (value == null) ? '—' : '${value.toStringAsFixed(1)} $unit';
    return Chip(label: Text('$label: $txt'));
  }
}
