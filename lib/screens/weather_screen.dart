import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/weather_providers.dart';

import '../models/city.dart';

class WeatherScreen extends ConsumerWidget {

const WeatherScreen({super.key});

@override

Widget build(BuildContext context, WidgetRef ref) {

final weather = ref.watch(weatherProvider);

final selectedCity = ref.watch(selectedCityProvider);

return Scaffold(

appBar: AppBar(

title: const Text('Weather App'),

centerTitle: true,

actions: [

IconButton(

onPressed: () {

ref.invalidate(weatherProvider);

},

icon: const Icon(Icons.refresh),

),

],

),

body: Center(

child: Column(

mainAxisAlignment: MainAxisAlignment.center,

children: [

// Choose City

DropdownButton<City>(

value: selectedCity,

items: const [

DropdownMenuItem(

value: cairo,

child: Text('Cairo'),

),

DropdownMenuItem(

value: amman,

child: Text('Amman'),

),

DropdownMenuItem(

value: riyadh,

child: Text('Riyadh'),

),

DropdownMenuItem(

value: dubai,

child: Text('Dubai'),

),

DropdownMenuItem(

value: london,

child: Text('London'),

),

],

onChanged: (city) {

if (city != null) {

ref

.read(selectedCityProvider.notifier)

.selectCity(city);

}

},

),

const SizedBox(height: 30),

// Weather Data

weather.when(

// Loading

loading: () {

return const CircularProgressIndicator();

},

// Data

data: (data) {

IconData weatherIcon;

if (data.temperature >= 30) {

weatherIcon = Icons.wb_sunny;

} else if (data.temperature <= 15) {

weatherIcon = Icons.ac_unit;

} else {

weatherIcon = Icons.cloud;

}

return Column(

children: [

Text(

selectedCity.name,

style: const TextStyle(

fontSize: 28,

fontWeight: FontWeight.bold,

),

),

const SizedBox(height: 20),

Icon(

weatherIcon,

size: 70,

),

const SizedBox(height: 20),

Text(

'${data.temperature} °C',

style: const TextStyle(fontSize: 30),

),

const SizedBox(height: 15),

Text(

'Wind Speed: ${data.windSpeed} km/h',

style: const TextStyle(fontSize: 20),

),

],

);

},

// Error

error: (error, stackTrace) {

return Column(

children: [

const Text(

'Something went wrong!',

style: TextStyle(

color: Colors.red,

fontSize: 20,

),

),

const SizedBox(height: 15),

ElevatedButton(

onPressed: () {

ref.
invalidate(weatherProvider);

},

  child: const Text('Try Again'),

),

],

);

},

),

],

),

),

);

}

}