import 'package:get/get.dart';
import 'package:krishi_mart/view/screens/employee/complete_employee/controller/complete_employee_profile_controller.dart';

class CompleteEmployeeProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CompleteEmployeeProfileController>(
      () => CompleteEmployeeProfileController(
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
      ),
    );
  }
}
