import 'package:flutter/material.dart';
import 'package:people_directory/model/person-model.dart';

class DetailsPerson extends StatelessWidget {
  const DetailsPerson({super.key, required this.person});
  final Result person;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(person.name ?? '')),

      body: Container(),
    );
  }
}
