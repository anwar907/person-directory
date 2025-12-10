import 'package:get/get.dart';
import 'package:people_directory/model/person-model.dart';
import 'package:people_directory/service/service-person.dart';

class PersonController extends GetxController {
  final personService = Get.put(ServicePerson());
  late Person person;

  @override
  void onInit() {
    fetchUser();
    super.onInit();
  }

  Future<void> fetchUser() async {
    person = await personService.fetchUser();

    update();
  }
}
