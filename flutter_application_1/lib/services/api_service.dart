import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/car_model.dart';

class ApiService {
  static const String baseUrl =
      'https://myfakeapi.com/api/cars';

  Future<List<CarModel>> getCars() async {
    final response =
        await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      List cars = data['cars'];

      return cars
          .map(
            (car) => CarModel.fromJson(car),
          )
          .toList();
    } else {
      throw Exception('Failed to load cars');
    }
  }
}