class Env {
  static const apiKey = String.fromEnvironment('NASA_API_KEY',
      defaultValue: 'OC2dUWmLdinkvO29PzikEuCx3O31jHN2s3bz5pUn');
  static const baseUrl =
      'https://api.nasa.gov/insight_weather/?feedtype=json&ver=1.0';
}