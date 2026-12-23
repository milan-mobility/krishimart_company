import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:krishi_mart/helpers/app_colors.dart';
import 'package:krishi_mart/helpers/app_responsive.dart';
import 'package:krishi_mart/helpers/styles.dart';
import 'package:krishi_mart/view/screens/employee/complete_employee/controller/complete_employee_profile_controller.dart';
import 'package:krishi_mart/view/screens/employee/complete_employee/widgets/employee_section_card.dart';
import 'package:krishi_mart/view/screens/employee/complete_employee/widgets/employee_text_field.dart';

class EmployeeReferralCard extends StatelessWidget {
  const EmployeeReferralCard({required this.controller, super.key});

  final CompleteEmployeeProfileController controller;

  @override
  Widget build(final BuildContext context) {
    return EmployeeSectionCard(
      icon: Icons.person_add_alt_1_outlined,
      title: 'Referral Information',
      subtitle: 'Were you referred by someone?',
      trailing: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppResponsive.value(10, tablet: 12),
          vertical: AppResponsive.value(4, tablet: 5),
        ),
        decoration: BoxDecoration(
          color: AppColors.employeeOptionalBg,
          borderRadius: BorderRadius.circular(
            AppResponsive.value(16, tablet: 20),
          ),
        ),
        child: Text('Optional'.tr, style: Styles.employeeOptionalBadge),
      ),
      child: Column(
        children: <Widget>[
          EmployeeTextField(
            label: 'Referral Name',
            hintText: 'Name of the referring person',
            controller: controller.txtReferralName,
            textCapitalization: TextCapitalization.words,
          ),
          Gap(AppResponsive.value(14, tablet: 18)),
          EmployeeTextField(
            label: 'Referral Mobile Number',
            hintText: 'Enter mobile number',
            controller: controller.txtReferralMobile,
            keyboardType: TextInputType.phone,
            maxLength: 10,
            textInputAction: TextInputAction.done,
            inputFormatters: <TextInputFormatter>[
              FilteringTextInputFormatter.digitsOnly,
            ],
            additionalValidator: controller.validateReferralMobile,
            prefixWidget: Container(
              margin: EdgeInsets.only(
                right: AppResponsive.value(10, tablet: 12),
              ),
              padding: EdgeInsets.symmetric(
                horizontal: AppResponsive.value(12, tablet: 14),
                vertical: AppResponsive.value(11, tablet: 13),
              ),
              decoration: BoxDecoration(
                color: AppColors.employeePhonePrefixBg,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(AppResponsive.value(11, tablet: 13)),
                  bottomLeft: Radius.circular(
                    AppResponsive.value(11, tablet: 13),
                  ),
                ),
                border: const Border(
                  right: BorderSide(color: AppColors.formBorder),
                ),
              ),
              child: Text('+91', style: Styles.employeePhonePrefix),
            ),
          ),
        ],
      ),
    );
  }
}
