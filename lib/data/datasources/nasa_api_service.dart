import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../config/env.dart';
import '../../core/failures.dart';
import '../../core/result.dart';
import '../../domain/entities/sol_weather.dart';

class NasaApiService {
  final http.Client _client;
  NasaApiService([http.Client? client]) : _client = client ?? http.Client();

  Future<Result<Map<String, dynamic>>> getRaw() async {
    final uri = Uri.parse('${Env.baseUrl}&api_key=${Env.apiKey}');
    try {
      final res = await _client.get(uri);
      if (res.statusCode != 200) {
        return Err(NetworkFailure('HTTP ${res.statusCode}'));
      }
      final Map<String, dynamic> jsonMap = json.decode(res.body);
      return Ok(jsonMap);
    } catch (e) {
      return Err(NetworkFailure('Erro de rede: $e'));
    }
  }

  /// Converte o JSON do InSight em uma lista de [SolWeather].
  Future<Result<List<SolWeather>>> getParsed() async {
    final raw = await getRaw();
    return raw.when(
      ok: (map) {
        try {
          final keys = (map['sol_keys'] as List?)?.cast<String>() ?? const <String>[];
          if (keys.isEmpty) {
            return const Err(EmptyDataFailure('Sem *sols* disponíveis no momento.'));
          }
          final list = <SolWeather>[];
          for (final solKey in keys) {
            final solObj = map[solKey] as Map<String, dynamic>?;

            DateTime? parseDate(dynamic v) =>
                v is String ? DateTime.tryParse(v) : null;

            num? pickNum(dynamic v) =>
                (v is num) ? v : (v is int) ? v.toDouble() : null;

            Map<String, num> parseWindDir(Map<String, dynamic>? wd) {
              if (wd == null) return {};
              final count = (wd['ct'] as num?) ?? 0;
              final Map<String, num> res = {};
              final Map<String, dynamic>? most = wd['most_common'] is Map<String, dynamic>
                  ? wd['most_common'] as Map<String, dynamic>
                  : null;
              // A API às vezes traz distribuição em WD.values.*; quando não houver, usa só most_common.
              final Map<String, dynamic>? values = wd['values'] is Map<String, dynamic>
                  ? wd['values'] as Map<String, dynamic>
                  : null;

              if (values != null && values.isNotEmpty) {
                // Alguns dumps têm valores por direção; normaliza por total (se houver).
                values.forEach((dir, v) {
                  final occ = (v is Map && v['ct'] is num) ? v['ct'] as num : 0;
                  if (count > 0) res[dir] = occ / count;
                });
              } else if (most != null && most['compass_point'] is String) {
                res[most['compass_point'] as String] = 1.0;
              }
              return res;
            }

            final at = solObj?['AT'] as Map<String, dynamic>?;
            final pre = solObj?['PRE'] as Map<String, dynamic>?;
            final hws = solObj?['HWS'] as Map<String, dynamic>?;
            final wd  = solObj?['WD']  as Map<String, dynamic>?;

            list.add(SolWeather(
              sol: solKey,
              firstUtc: parseDate(solObj?['First_UTC']),
              lastUtc:  parseDate(solObj?['Last_UTC']),
              tempMin: pickNum(at?['mn']),
              tempMax: pickNum(at?['mx']),
              pressureAvg: pickNum(pre?['av']),
              windSpeedAvg: pickNum(hws?['av']),
              windDirFrequencies: parseWindDir(wd),
            ));
          }
          // Do mais recente p/ o mais antigo
          list.sort((a, b) => (b.sol).compareTo(a.sol));
          return Ok(list);
        } catch (e) {
          return Err(ParseFailure('Falha ao interpretar JSON: $e'));
        }
      },
      err: (f) => Err(f),
    );
  }
}
