import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:krishi_mart/helpers/app_responsive.dart';
import 'package:krishi_mart/view/screens/employee/complete_employee/controller/complete_employee_profile_controller.dart';
import 'package:krishi_mart/view/screens/employee/complete_employee/widgets/employee_section_card.dart';
import 'package:krishi_mart/view/screens/employee/complete_employee/widgets/employee_text_field.dart';

class EmployeeBasicInfoCard extends StatelessWidget {
  const EmployeeBasicInfoCard({required this.controller, super.key});

  final CompleteEmployeeProfileController controller;

  @override
  Widget build(final BuildContext context) {
    return EmployeeSectionCard(
      icon: Icons.badge_outlined,
      title: 'Basic Information',
      subtitle: 'Primary identity details of the employee',
      child: Column(
        children: <Widget>[
          EmployeeTextField(
            label: 'Employee Name',
            hintText: 'Enter employee full name',
            controller: controller.txtEmployeeName,
            isRequired: true,
            suffixIcon: Icons.person_outline,
            textCapitalization: TextCapitalization.words,
          ),
          Gap(AppResponsive.value(14, tablet: 18)),
          EmployeeTextField(
            label: 'Company Name',
            hintText: 'Search or select company',
            controller: controller.txtCompanyName,
            isRequired: true,
            suffixIcon: Icons.business_outlined,
            textCapitalization: TextCapitalization.words,
          ),
          Gap(AppResponsive.value(14, tablet: 18)),
          EmployeeTextField(
            label: 'Designation',
            hintText: 'Enter designation',
            controller: controller.txtDesignation,
            isRequired: true,
            suffixIcon: Icons.work_outline,
            textCapitalization: TextCapitalization.words,
          ),
          Gap(AppResponsive.value(14, tablet: 18)),
          EmployeeTextField(
            label: 'Email Address',
            hintText: 'name@company.com',
            controller: controller.txtEmail,
            isRequired: true,
            suffixIcon: Icons.mail_outline,
            keyboardType: TextInputType.emailAddress,
            helperText:
                'An account verification link will be sent to this email.',
            additionalValidator: controller.validateEmail,
          ),
        ],
      ),
    );
  }
}
