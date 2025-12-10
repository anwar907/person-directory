import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:people_directory/controller/person-constoller.dart';
import 'package:people_directory/view/details_person.dart';

class ListPerson extends StatelessWidget {
  const ListPerson({super.key});

  @override
  Widget build(BuildContext context) {
    final personController = PersonController();
    final person = personController.person.results ?? [];
    return Scaffold(
      appBar: AppBar(title: Text('List Person')),
      body: GetBuilder<PersonController>(
        init: personController,
        builder: (context) {
          return ListView.builder(
            itemCount: person.length,
            itemBuilder: (context, index) {
              log('tampil di UI  ${person[index]}');
              return ListTile(
                onTap: () => Get.to(DetailsPerson(person: person[index])),
                title: Text(person[index].name ?? ''),
                subtitle: Text(person[index].eyeColor ?? ''),
              );
            },
          );
        },
      ),
    );
  }
}
