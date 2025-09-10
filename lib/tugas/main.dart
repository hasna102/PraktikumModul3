import 'package:flutter/material.dart';

void main() {
  runApp(WeatherApp());
}

class WeatherApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.pink[50],
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Kota
              Text(
                "Malang",
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),

              // Suhu utama
              Text(
                "25°",
                style: TextStyle(fontSize: 80, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 40),

              // Cuaca harian
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  WeatherItem(
                    day: "Minggu",
                    icon: Icons.wb_sunny,
                    temp: "20°C",
                  ),
                  WeatherItem(day: "Senin", icon: Icons.cloud, temp: "23°C"),
                  WeatherItem(
                    day: "Selasa",
                    icon: Icons.cloud_queue,
                    temp: "22°C",
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class WeatherItem extends StatelessWidget {
  final String day;
  final IconData icon;
  final String temp;

  const WeatherItem({
    required this.day,
    required this.icon,
    required this.temp,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(day, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
        SizedBox(height: 8),
        Icon(icon, size: 40),
        SizedBox(height: 8),
        Text(temp, style: TextStyle(fontSize: 16)),
      ],
    );
  }
}
