import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:people_directory/controller/person_constoller.dart';
import 'package:people_directory/view/widgets/sekeleton_widget.dart';

import 'widgets/card_user.dart';

class ListPerson extends StatelessWidget {
  const ListPerson({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PersonController());

    return Scaffold(
      appBar: AppBar(title: Text('List Person')),
      body: Obx(() {
        if (controller.isLoading.value && controller.listPerson.isEmpty) {
          if (controller.errorMessage.isNotEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(controller.errorMessage.value),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => controller.fetchUser(isRefresh: true),
                    child: Text('Retry'),
                  ),
                ],
              ),
            );
          }
          return ListView.builder(
            itemCount: 10,
            itemBuilder: (context, index) => SekeletonWidget(),
          );
        }

        return NotificationListener<ScrollNotification>(
          onNotification: (notification) {
            if (notification.metrics.pixels >=
                notification.metrics.maxScrollExtent * 0.9) {
              controller.loadMore();
            }
            return false;
          },
          child: RefreshIndicator(
            onRefresh: () => controller.fetchUser(isRefresh: true),
            child: ListView.builder(
              itemCount:
                  controller.listPerson.length +
                  (controller.hasMore.value ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == controller.listPerson.length) {
                  return Center(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: CircularProgressIndicator(),
                    ),
                  );
                }
                return CardUser(person: controller.listPerson[index]);
              },
            ),
          ),
        );
      }),
    );
  }
}
