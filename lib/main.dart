import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'data/datasources/nasa_api_service.dart';
import 'data/repositories/weather_repository_impl.dart';
import 'domain/repositories/weather_repository.dart';
import 'presentation/controllers/insight_controller.dart';
import 'presentation/views/home_page.dart';

void main() {
  // Injeção manual simples (Dependency Inversion)
  final service = NasaApiService();
  final WeatherRepository repo = WeatherRepositoryImpl(service);
  runApp(MyApp(repo: repo));
}

class MyApp extends StatelessWidget {
  final WeatherRepository repo;
  const MyApp({super.key, required this.repo});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => InsightController(repo)..load(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'InSight • Mars Weather',
        theme: ThemeData(
          colorSchemeSeed: Colors.deepPurple,
          useMaterial3: true,
        ),
        home: const HomePage(),
      ),
    );
  }
}
