import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:people_directory/view/list_person.dart';

void main() {
  runApp(
    GetMaterialApp(debugShowCheckedModeBanner: false, home: const MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const ListPerson(),
    );
  }
}
