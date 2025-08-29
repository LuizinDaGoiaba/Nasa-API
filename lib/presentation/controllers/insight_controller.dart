import 'package:flutter/foundation.dart';
import '../../../core/failures.dart';
import '../../../core/result.dart';
import '../../../domain/entities/sol_weather.dart';
import '../../../domain/repositories/weather_repository.dart';

enum UiState { idle, loading, ready, error, empty }

class InsightController extends ChangeNotifier {
  final WeatherRepository repo;
  InsightController(this.repo);

  UiState state = UiState.idle;
  String? error;
  List<SolWeather> sols = const [];

  Future<void> load() async {
    state = UiState.loading;
    error = null;
    notifyListeners();

    final res = await repo.fetchLatest();
    res.when(
      ok: (list) {
        if (list.isEmpty) {
          state = UiState.empty;
        } else {
          sols = list;
          state = UiState.ready;
        }
      },
      err: (Failure f) {
        error = f.message;
        state = (f is EmptyDataFailure) ? UiState.empty : UiState.error;
      },
    );
    notifyListeners();
  }
}
