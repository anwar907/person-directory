import 'dart:convert';
import 'dart:developer';

import 'package:get/get_connect.dart';
import 'package:http/http.dart' as http;

import '../model/person-model.dart';

class ServicePerson extends GetConnect {
  @override
  void onInit() {
    fetchUser();
    super.onInit();
  }

  Future<Person> fetchUser() async {
    try {
      final response = await http.get(
        Uri.parse('https://swapi.dev/api/people/?page=1'),
      );

      final result = jsonDecode(response.body);

      log('isi response nya ${response.body}');

      return Person.fromJson(result);
    } on Exception catch (error) {
      throw Exception(error);
    }
  }

  
}
