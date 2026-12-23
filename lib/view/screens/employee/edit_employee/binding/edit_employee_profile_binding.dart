import 'package:get/get.dart';
import 'package:krishi_mart/view/screens/employee/edit_employee/controller/edit_employee_profile_controller.dart';

class EditEmployeeProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EditEmployeeProfileController>(
      () => EditEmployeeProfileController(Get.find(), Get.find(), Get.find()),
    );
  }
}
