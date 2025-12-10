import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:people_directory/view/details_person.dart';

import '../../model/person_model.dart';

class CardUser extends StatelessWidget {
  const CardUser({super.key, required this.person});
  final Result person;
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          ListTile(
            onTap: () {
              Get.to(() => DetailsPerson(personId: person.id ?? 0));
            },
            leading: const Icon(Icons.person),
            title: Text(person.name ?? ''),
            subtitle: Text('${person.height ?? ''}cm | ${person.mass ?? ''}kg'),
            trailing: Text(person.gender?.name ?? ''),
          ),
        ],
      ),
    );
  }
}
