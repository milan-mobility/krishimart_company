import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:krishi_mart/helpers/app_colors.dart';
import 'package:krishi_mart/helpers/app_responsive.dart';
import 'package:krishi_mart/view/screens/employee/complete_employee/controller/complete_employee_profile_controller.dart';
import 'package:krishi_mart/view/screens/employee/complete_employee/widgets/employee_basic_info_card.dart';
import 'package:krishi_mart/view/screens/employee/complete_employee/widgets/employee_form_app_bar.dart';
import 'package:krishi_mart/view/screens/employee/complete_employee/widgets/employee_info_banner.dart';
import 'package:krishi_mart/view/screens/employee/complete_employee/widgets/employee_location_card.dart';
import 'package:krishi_mart/view/screens/employee/complete_employee/widgets/employee_photo_picker.dart';
import 'package:krishi_mart/view/screens/employee/complete_employee/widgets/employee_referral_card.dart';
import 'package:krishi_mart/view/screens/employee/complete_employee/widgets/employee_submit_footer.dart';
import 'package:krishi_mart/view/screens/employee/complete_employee/widgets/employee_support_bottom_sheet.dart';

class CompleteEmployeeProfileScreen
    extends GetView<CompleteEmployeeProfileController> {
  const CompleteEmployeeProfileScreen({super.key});

  @override
  Widget build(final BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.employeePageBackground,
      appBar: EmployeeFormAppBar(
        onBackPressed: controller.handleBack,
        onHelpPressed: () => EmployeeSupportBottomSheet.show(
          onCallPressed: controller.callHelpline,
          onEmailPressed: controller.emailSupport,
        ),
      ),
      body: SafeArea(
        top: false,
        child: Form(
          key: controller.formKey,
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              AppResponsive.value(16, tablet: 28),
              AppResponsive.value(16, tablet: 24),
              AppResponsive.value(16, tablet: 28),
              AppResponsive.value(28, tablet: 36),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                // const EmployeeRegistrationHeader(),
                Gap(AppResponsive.value(22, tablet: 28)),
                Center(
                  child: Obx(
                    () => EmployeePhotoPicker(
                      photoPath: controller.profilePicture.value,
                      onTap: controller.pickProfilePhoto,
                    ),
                  ),
                ),
                Gap(AppResponsive.value(22, tablet: 28)),
                EmployeeBasicInfoCard(controller: controller),
                Gap(AppResponsive.value(16, tablet: 20)),
                EmployeeLocationCard(controller: controller),
                Gap(AppResponsive.value(16, tablet: 20)),
                EmployeeReferralCard(controller: controller),
                Gap(AppResponsive.value(16, tablet: 20)),
                const EmployeeInfoBanner(),
                Gap(AppResponsive.value(20, tablet: 24)),
                EmployeeSubmitFooter(
                  onSubmit: controller.submitProfile,
                  onCallHelpline: controller.callHelpline,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
