import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:krishi_mart/helpers/app_colors.dart';
import 'package:krishi_mart/helpers/app_responsive.dart';
import 'package:krishi_mart/view/screens/employee/complete_employee/widgets/employee_form_app_bar.dart';
import 'package:krishi_mart/view/screens/employee/complete_employee/widgets/employee_photo_picker.dart';
import 'package:krishi_mart/view/screens/employee/complete_employee/widgets/employee_support_bottom_sheet.dart';
import 'package:krishi_mart/view/screens/employee/edit_employee/controller/edit_employee_profile_controller.dart';
import 'package:krishi_mart/view/screens/employee/edit_employee/widgets/edit_employee_basic_info_card.dart';
import 'package:krishi_mart/view/screens/employee/edit_employee/widgets/edit_employee_location_card.dart';
import 'package:krishi_mart/view/screens/employee/edit_employee/widgets/edit_employee_referral_card.dart';
import 'package:krishi_mart/view/screens/employee/edit_employee/widgets/edit_employee_submit_footer.dart';

class EditEmployeeProfileScreen extends GetView<EditEmployeeProfileController> {
  const EditEmployeeProfileScreen({super.key});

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
        child: Obx(
          () => controller.isLoading.value
              ? const Center(
                  child: CircularProgressIndicator(
                    color: AppColors.employeePrimaryButton,
                  ),
                )
              : Column(
                  children: [
                    Expanded(
                      child: Form(
                        key: controller.formKey,
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Center(
                                child: Obx(
                                  () => EmployeePhotoPicker(
                                    photoPath: controller.profilePicture.value,
                                    onTap: controller.pickProfilePhoto,
                                  ),
                                ),
                              ),
                              Gap(AppResponsive.value(22, tablet: 28)),
                              EditEmployeeBasicInfoCard(controller: controller),
                              Gap(AppResponsive.value(16, tablet: 20)),
                              EditEmployeeLocationCard(controller: controller),
                              Gap(AppResponsive.value(16, tablet: 20)),
                              EditEmployeeReferralCard(controller: controller),
                              Gap(AppResponsive.value(22, tablet: 26)),
                            ],
                          ),
                        ),
                      ),
                    ),
                    EditEmployeeSubmitFooter(
                      onSubmit: controller.submitProfile,
                      onCallHelpline: controller.callHelpline,
                    ),
                  ],
                ).paddingSymmetric(
                  horizontal: AppResponsive.value(16, tablet: 28),
                ),
        ),
      ),
    );
  }
}
