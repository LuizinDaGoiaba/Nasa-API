import '../../core/result.dart';
import '../../domain/entities/sol_weather.dart';
import '../../domain/repositories/weather_repository.dart';
import '../datasources/nasa_api_service.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  final NasaApiService api;
  WeatherRepositoryImpl(this.api);

  @override
  Future<Result<List<SolWeather>>> fetchLatest() => api.getParsed();
}
