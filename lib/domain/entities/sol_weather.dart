class SolWeather {
  final String sol; // ex: "1000"
  final DateTime? firstUtc;
  final DateTime? lastUtc;
  final num? tempMin; // AT.mn
  final num? tempMax; // AT.mx
  final num? pressureAvg; // PRE.av
  final num? windSpeedAvg; // HWS.av
  final Map<String, num> windDirFrequencies; // "N":0.12, "NE":0.08, ...

  SolWeather({
    required this.sol,
    this.firstUtc,
    this.lastUtc,
    this.tempMin,
    this.tempMax,
    this.pressureAvg,
    this.windSpeedAvg,
    this.windDirFrequencies = const {},
  });
}
