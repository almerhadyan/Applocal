import 'dart:convert';
import 'package:http/http.dart' as http;

/// Data cuaca sederhana dari Open-Meteo.
class Weather {
  final double temperature;
  final double windSpeed;
  final String condition;
  final String emoji;
  const Weather(this.temperature, this.windSpeed, this.condition, this.emoji);
}

/// Memanggil API publik Open-Meteo (gratis, tanpa API key).
/// Dokumentasi: https://open-meteo.com/en/docs
class WeatherService {
  static Future<Weather> fetch(double lat, double lng) async {
    final uri = Uri.https('api.open-meteo.com', '/v1/forecast', {
      'latitude': '$lat',
      'longitude': '$lng',
      'current': 'temperature_2m,weather_code,wind_speed_10m',
    });

    final res = await http.get(uri).timeout(const Duration(seconds: 8));
    if (res.statusCode != 200) {
      throw Exception('Gagal memuat cuaca (${res.statusCode})');
    }

    final current = jsonDecode(res.body)['current'] as Map<String, dynamic>;
    final code = (current['weather_code'] as num).toInt();
    final info = _describe(code);
    return Weather(
      (current['temperature_2m'] as num).toDouble(),
      (current['wind_speed_10m'] as num).toDouble(),
      info.$1,
      info.$2,
    );
  }

  // Terjemahan kode cuaca WMO -> teks Indonesia.
  static (String, String) _describe(int code) {
    if (code == 0) return ('Cerah', '☀️');
    if (code <= 3) return ('Berawan', '⛅');
    if (code <= 48) return ('Berkabut', '🌫️');
    if (code <= 67) return ('Hujan', '🌧️');
    if (code <= 77) return ('Salju', '❄️');
    if (code <= 82) return ('Hujan Lebat', '🌦️');
    return ('Badai Petir', '⛈️');
  }
}
