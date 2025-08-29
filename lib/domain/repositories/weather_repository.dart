import '../../core/result.dart';
import '../../core/failures.dart';
import '../entities/sol_weather.dart';

abstract class WeatherRepository {
  Future<Result<List<SolWeather>>> fetchLatest();
}
