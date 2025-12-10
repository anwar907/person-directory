import 'dart:developer';

import 'package:get/get.dart';
import 'package:people_directory/model/person_model.dart';
import 'package:people_directory/service/service_person.dart';

class PersonController extends GetxController {
  final personService = Get.put(ServicePerson());
  final listPerson = <Result>[].obs;
  final isLoading = false.obs;
  final errorMessage = ''.obs;
  final currentPage = 1.obs;
  final hasMore = true.obs;
  final person = Result().obs;

  @override
  void onInit() {
    super.onInit();
    fetchUser();
  }

  Future<void> fetchUser({bool isRefresh = false}) async {
    try {
      if (isRefresh) {
        currentPage.value = 1;
        hasMore.value = true;
        listPerson.clear();
      }

      isLoading.value = true;
      errorMessage.value = '';

      final person = await personService.fetchUser(currentPage.value);
      listPerson.addAll(person.results ?? []);
      hasMore.value = person.next != null;

      log('isi person ${person.results}');
    } catch (e) {
      errorMessage.value = e.toString();
      log('Error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void loadMore() {
    if (!isLoading.value && hasMore.value) {
      currentPage.value++;
      fetchUser();
    }
  }

  Future<void> fetchUserDetails(int id) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final result = await personService.fetchUserDetails(id);
      person.value = result;
      log('isi person $person');
    } catch (e) {
      errorMessage.value = e.toString();
      log('Error: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
