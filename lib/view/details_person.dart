import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/person_constoller.dart';

class DetailsPerson extends StatelessWidget {
  const DetailsPerson({super.key, required this.personId});
  final int personId;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PersonController());

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.fetchUserDetails(personId);
    });

    return Scaffold(
      appBar: AppBar(title: Text('Person Details')),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        final person = controller.person.value;
        return Padding(
          padding: const .all(12),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                person.name ?? '',
                style: TextStyle(fontSize: 16, fontWeight: .bold),
              ),
              ListTile(
                contentPadding: .zero,
                title: Text(
                  'Height: ${person.height ?? ''}cm | ${person.mass ?? ''}kg | ${person.gender?.name ?? ''}',
                ),
                subtitle: Text(
                  'Birth: ${person.birthYear ?? ''} | Films: ${person.films?.length ?? 0} | Vehicles: ${person.vehicles?.length ?? 0}',
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
