import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:dio/dio.dart';

import '../models/weather.dart';

import '../models/city.dart';

import '../repo/weather_repo.dart';

// Dio Provider

final dioProvider = Provider<Dio>((ref) {

  return Dio(

    BaseOptions(

      connectTimeout: const Duration(seconds: 5),

      receiveTimeout: const Duration(seconds: 5),

    ),

  );

});

// Weather Repository Provider

final weatherRepoProvider = Provider<WeatherRepo>((ref) {

  final dio = ref.watch(dioProvider);

  return WeatherRepo(dio);

});

// Cities

const cairo = City(

  name: 'Cairo',

  latitude: 30.04,

  longitude: 31.24,

);

const amman = City(

  name: 'Amman',

  latitude: 31.95,

  longitude: 35.93,

);

const riyadh = City(

  name: 'Riyadh',

  latitude: 24.71,

  longitude: 46.68,

);

const dubai = City(

  name: 'Dubai',

  latitude: 25.20,

  longitude: 55.27,

);

const london = City(

  name: 'London',

  latitude: 51.51,

  longitude: -0.13,

);

// City Notifier

class CityNotifier extends Notifier<City> {

  @override

  City build() {

    return cairo;

  }

  void selectCity(City city) {

    state = city;

  }

}

// Selected City Provider

final selectedCityProvider =

NotifierProvider<CityNotifier, City>(

  CityNotifier.new,

);

// Weather Provider

final weatherProvider = FutureProvider<Weather>((ref) async {

  final city = ref.watch(selectedCityProvider);

  final repo = ref.watch(weatherRepoProvider);

  // Show loading for 2 seconds

  await Future.delayed(const Duration(seconds: 2));

  return repo.getWeather(

    city.latitude,

    city.longitude,

  );

});