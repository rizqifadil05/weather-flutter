import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:weather/models/weather_model.dart';
import 'package:weather/services/weather_service.dart';
import 'package:weather/widget/card_widget.dart';


class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  Weather? _weather;
  bool _isLoading = false;

  Future<void> _getWeather(String city) async {
    setState(() {
      _isLoading = true;
    });
    try {
      final service = WeatherService(
        apiKey: '994f7d24db0537a54f5bcf6c16c4ff88',
      );
      final weather = await service.fetchWeather(city);
      setState(() => _weather = weather);
    } catch (e) {
      setState(() => _weather = null);
    } finally {
      setState(() => _isLoading = false);
    }
  }

  String getWeatherAnimation() {
    final main = _weather?.mainCondition.toLowerCase();

    switch (main) {
      case 'clear':
        return 'assets/icons/sunny.json';
      case 'clouds':
        return 'assets/icons/cloudy.json';
      case 'rain':
        return 'assets/icons/rainy.json';
      case 'snow':
        return 'assets/icons/snowy.json';
      case 'thunderstorm':
        return 'assets/icons/storm.json';
      case 'haze':
        return 'assets/icons/foggy.json';
      default:
        return 'assets/icons/sunny.json';
    }
  }

  LinearGradient getBackgroundGradient() {
    final condition = _weather?.mainCondition.toLowerCase() ?? "";

    switch (condition) {
      case "clear":
        return const LinearGradient(
          colors: [Color(0xFF6dd5ed), Color(0xFF2193b0)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
      case "clouds":
        return LinearGradient(
          colors: [Colors.blueGrey.shade100, Colors.blueGrey.shade300],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
      case "rain":
        return LinearGradient(
          colors: [Colors.blueGrey, Colors.indigo.shade800],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
      case "thunderstorm":
        return const LinearGradient(
          colors: [Color(0xFF4286f4), Color(0xFF373B44)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
      case "snow":
        return const LinearGradient(
          colors: [Colors.white, Colors.blueAccent],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
      case "mist":
      case "fog":
      case "haze":
        return LinearGradient(
          colors: [Colors.grey.shade400, Colors.grey.shade200],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
      default:
        return const LinearGradient(
          colors: [Colors.grey, Colors.white],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: Container(
        decoration: BoxDecoration(
          gradient: getBackgroundGradient(),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Center(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    //search Bar
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.2),
                            blurRadius: 8,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: TextField(
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.search, color: Colors.grey),
                          hintText: 'Input Location...',
                          hintStyle: GoogleFonts.poppins(
                            color: Colors.grey[400],
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(vertical: 15),
                        ),
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey[800],
                        ),
                        onSubmitted: (value) {
                          if (value.isNotEmpty) {
                            _getWeather(value);
                          }
                        },
                      ),
                    ),
                    SizedBox(height: 50),
                    //Nama kota
                    Text(
                      _weather?.cityName ?? 'Location Not Found',
                      style: GoogleFonts.poppins(
                        fontSize: 35,
                        height: 1.5,
                        wordSpacing: 0.25,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 30),
                    //Animasi cuaca dan temperatur
                    Column(
                      children: [
                        SizedBox(
                          height: 220,
                          width: 220,
                          child: Lottie.asset(getWeatherAnimation()),
                        ),
                        SizedBox(height: 20),
                        Text(
                          "${_weather?.temperature.round() ?? '--'}°C",
                          style: GoogleFonts.poppins(
                            fontSize: 60,
                            wordSpacing: 0.3,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 20),
                        Text(
                          _weather?.mainCondition ?? '--', 
                          style: GoogleFonts.poppins(
                            fontSize: 28,
                            height: 1.5,
                            fontWeight: FontWeight.w400,
                            color: Colors.grey[600],
                          ),
                        ),
                        SizedBox(height: 30),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            InfoCard(
                              icon: Icons.water_drop,
                              iconColor: Colors.blue,
                              label: 'Humidity',
                              value: _weather != null
                                  ? '${_weather!.humidity}%'
                                  : '--',
                              valueSize: 16,
                              labelSize: 16,
                            ),
                            InfoCard(
                              icon: Icons.air,
                              iconColor: Colors.green,
                              label: 'Wind',
                              value: '${_weather?.windSpeed} m/s',
                              valueSize: 16,
                              labelSize: 16,
                            ),
                            InfoCard(
                              icon: Icons.thermostat,
                              iconColor: Colors.red,
                              label: 'Feels Like',
                              value: '${_weather?.feelsLike}°',
                              valueSize: 16,
                              labelSize: 16,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}