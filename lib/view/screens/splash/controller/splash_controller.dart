import 'package:get/get.dart';
import 'package:krishi_mart/data/controllers/common_controller.dart';
import 'package:krishi_mart/data/pref_helper/shared_pref_helper.dart';
import 'package:krishi_mart/helpers/notification/notification_service.dart';
import 'package:krishi_mart/routes/route_helper.dart';
import 'package:krishi_mart/utils/app_enums.dart';

class SplashController extends GetxController {
  SplashController(this.sharedPref);

  final SharedPreferenceHelper sharedPref;

  double progress = 0.0;

  @override
  void onInit() {
    super.onInit();
    _startProgress();
  }

  Future<void> _startProgress() async {
    const totalDuration = Duration(seconds: 3);
    const interval = Duration(milliseconds: 30);

    final int steps = totalDuration.inMilliseconds ~/ interval.inMilliseconds;

    for (int i = 0; i <= steps; i++) {
      progress = i / steps;
      update();

      await Future.delayed(interval);
    }

    if (sharedPref.isLoggedIn) {
      if (sharedPref.hasProfileCompleted) {
        if (sharedPref.getUserRole == UserType.company.name) {
          await Get.find<CommonController>().getCompanyUserDetail();
          Get.offAllNamed(RouteHelper.companyHomeScreen);
        } else {
          Get.find<CommonController>().getDealerData();
          Get.offAllNamed(RouteHelper.dealerHome);
        }
      } else {
        if (sharedPref.getUserRole == UserType.company.name) {
          Get.offAllNamed(RouteHelper.completeCompanyProfile);
        } else if (sharedPref.getUserRole == UserType.employee.name) {
          Get.offAllNamed(RouteHelper.completeEmployeeProfile);
        } else {
          Get.offAllNamed(RouteHelper.completeDealerProfile);
        }
      }
    } else {
      Get.offAllNamed(RouteHelper.userRole);
    }

    // A notification tap can be received before the splash destination exists.
    // Release it only after the app's initial route has been selected.
    NotificationService().markInitialNavigationReady();
  }
}
