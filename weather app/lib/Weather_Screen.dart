import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:namer_app/Additional_info_item.dart';

import 'package:namer_app/Hourly_Forecast_item.dart';

// If you want to use DateFormat, make sure to import the intl package:
// 

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  // double temp = 0; // Initialize temp with a default value

  // Future getCurrentWeather() async {
  //   try {
  //     String cityName = 'London';
  //     final res = await http.get(
  //       Uri.parse(
  //         'https://http://api.openweathermap.org/data/2.5/forecast?$cityName&APPID=$openWeatherAPIkey',
  //       ),
  //     );
  //     final data = jsonDecode(res.body);

  //     if (data['cod'] != '200') {
  //       throw 'An unexpected error occurred';
  //     }

  //     setState(() {
  //       temp = data['list'][0]['main']['temp'] ?? 0;
  //     });
       
  //   } catch (e) {
  //     throw e.toString();
  //   }
  //   // fetch current weather data from API
  //   // String cityName = 'London';
  // }

  // // 02a171f4c98921481225075df6858f40
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Weather App',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              // Add your refresh logic here
              print('refresh');
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // main weather card
                  SizedBox(
                    width: double.infinity,
                    child: Card(
                      elevation: 10,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              children: [
                                Text(
                                  '270°K',
                                  style: const TextStyle(
                                    fontSize: 32,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                const Icon(Icons.cloud, size: 64),
                                const SizedBox(height: 16),
                                const Text(
                                  'rain',
                                  style: TextStyle(fontSize: 20),
                                ),
                                const SizedBox(height: 16),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Weather Forecast',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  // const SingleChildScrollView(
                  //   scrollDirection: Axis.horizontal,
                  //   child: Row(
                  //     children: [
                  //       HourlyForecastItem(
                  //         time: '00:00',
                  //         icon: Icons.cloud,
                  //         temperature: '301.22',
                  //       ),
                  //       HourlyForecastItem(
                  //         time: '03:00',
                  //         icon: Icons.sunny,
                  //         temperature: '300.52',
                  //       ),
                  //       HourlyForecastItem(
                  //         time: '06:00',
                  //         icon: Icons.cloud,
                  //         temperature: '302.22',
                  //       ),
                  //       HourlyForecastItem(
                  //         time: '09:00',
                  //         icon: Icons.sunny,
                  //         temperature: '300.12',
                  //       ),
                  //       HourlyForecastItem(
                  //         time: '12:00',
                  //         icon: Icons.cloud,
                  //         temperature: '304.12',
                  //       ),
                  //     ],
                  //   ),
                  // ),
                  SizedBox(
                    height: 120,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 5,
                      itemBuilder: (context, index) {
                        return HourlyForecastItem(
                          time: '12:00',
                          icon: Icons.cloud,
                          temperature: '301.22',
                        );
                      },),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Additional information',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      AdditionalInfoItem(
                        icon: Icons.water_drop,
                        label: 'Humidity',
                        value: '91%',
                      ),
                      AdditionalInfoItem(
                        icon: Icons.air,
                        label: 'Wind',
                        value: '7.5',
                      ),
                      AdditionalInfoItem(
                        icon: Icons.beach_access,
                        label: 'Pressure',
                        value: '1000',
                      ),
                    ],
                  ),
                ],
              ),
            ),
    );
  }
}
