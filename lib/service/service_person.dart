import 'dart:convert';

import 'package:get/get_connect.dart';
import 'package:http/http.dart' as http;

import '../model/person_model.dart';

class ServicePerson extends GetConnect {
  Future<Person> fetchUser(int page) async {
    final response = await http.get(
      Uri.parse('https://swapi.dev/api/people/?page=$page'),
    );

    if (response.statusCode == 200) {
      return Person.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
  }

  Future<Result> fetchUserDetails(int id) async {
    final response = await http.get(
      Uri.parse('https://swapi.dev/api/people/$id'),
    );
    if (response.statusCode == 200) {
      return Result.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
  }
}
