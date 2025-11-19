import 'dart:convert';
import 'package:daymate/drawer.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  static String? latestWeatherDescription;

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  final TextEditingController _cityController = TextEditingController();
  Map<String, dynamic>? _weatherData;
  bool _isLoading = false;
  final String apiKey = "c4dbfcb82e434ae38d062454251011";

  Future<void> _fetchWeather(String city) async {
    setState(() => _isLoading = true);

    try {
      final url = Uri.parse(
        "https://api.weatherapi.com/v1/forecast.json?key=$apiKey&q=$city&days=3&aqi=no&alerts=no",
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        // 🔥 Save the weather description globally
        WeatherPage.latestWeatherDescription =
            data['current']['condition']['text'];
        setState(() {
          _weatherData = jsonDecode(response.body);
          _isLoading = false;
        });
      } else {
        setState(() => _isLoading = false);
        _showError("City not found!");
      }
    } catch (e) {
      setState(() => _isLoading = false);
      _showError("Something went wrong. Check your internet!");
    }
  }

  String _getBackgroundImage() {
    if (_weatherData == null) return "assets/sunny.png";

    final condition = _weatherData!['current']['condition']['text']
        .toString()
        .toLowerCase();

    if (condition.contains("rain")) return "assets/rainy.png";
    if (condition.contains("cloud")) return "assets/cloudy.png";
    if (condition.contains("sun") || condition.contains("clear"))
      return "assets/sunny.png";
    if (condition.contains("fog") || condition.contains("mist"))
      return "assets/foggy.png";
    if (condition.contains("wind")) return "assets/windy.png";

    return "assets/sunny.png";
  }

  void _showError(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sky Scope 🌦️"),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 176, 119, 135),
      ),
      drawer: AppDrawer(),

      body: Stack(
        children: [
          if (_weatherData != null)
            Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(_getBackgroundImage()),
                  fit: BoxFit.cover,
                ),
              ),
            ),

          Container(color: Colors.white.withOpacity(0.2)),

          SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const SizedBox(height: 50),

                TextField(
                  controller: _cityController,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.8),
                    hintText: "Enter City Name",
                    prefixIcon: const Icon(Icons.location_city),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                ElevatedButton.icon(
                  onPressed: () {
                    if (_cityController.text.isNotEmpty) {
                      _fetchWeather(_cityController.text.trim());
                    } else {
                      _showError("Please enter a city name");
                    }
                  },
                  icon: const Icon(Icons.search, color: Colors.white),
                  label: const Text(
                    "Get Weather",
                    style: TextStyle(color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 109, 47, 65),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 12,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                if (_isLoading) const CircularProgressIndicator(),

                if (_weatherData != null && !_isLoading) ...[
                  _buildCurrentWeather(),
                  const SizedBox(height: 30),
                  _buildForecast(),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentWeather() {
    final current = _weatherData!['current'];
    final location = _weatherData!['location'];

    return Card(
      color: Colors.white.withOpacity(0.3), // 🔥 transparent card
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              "${location['name']}, ${location['country']}",
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              "${current['temp_c']}°C",
              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
            ),
            Text(
              current['condition']['text'],
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 15),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _infoTile(
                  Icons.water_drop,
                  "Humidity",
                  "${current['humidity']}%",
                ),
                _infoTile(Icons.air, "Wind", "${current['wind_kph']} km/h"),
                _infoTile(
                  Icons.thermostat,
                  "Feels Like",
                  "${current['feelslike_c']}°C",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildForecast() {
    final forecastDays = _weatherData!['forecast']['forecastday'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "3-Day Forecast",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 10),

        ...forecastDays.map<Widget>((day) {
          final date = DateFormat(
            'EEE, MMM d',
          ).format(DateTime.parse(day['date']));

          final condition = day['day']['condition']['text'];
          final maxTemp = day['day']['maxtemp_c'];
          final minTemp = day['day']['mintemp_c'];

          return Card(
            color: Colors.white.withOpacity(
              0.3,
            ), // 🔥 transparent forecast cards
            elevation: 0,
            child: ListTile(
              leading: const Icon(Icons.calendar_today),
              title: Text(date),
              subtitle: Text(condition),
              trailing: Text("$minTemp°C - $maxTemp°C"),
            ),
          );
        }).toList(),
      ],
    );
  }

  Widget _infoTile(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, color: Colors.pink[400]),
        const SizedBox(height: 4),
        Text(label),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }
}
