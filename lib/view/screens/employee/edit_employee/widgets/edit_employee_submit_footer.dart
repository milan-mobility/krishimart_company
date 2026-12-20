import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:krishi_mart/helpers/app_colors.dart';
import 'package:krishi_mart/helpers/app_responsive.dart';
import 'package:krishi_mart/helpers/styles.dart';

class EditEmployeeSubmitFooter extends StatelessWidget {
  const EditEmployeeSubmitFooter({
    required this.onSubmit,
    required this.onCallHelpline,
    super.key,
  });

  final VoidCallback onSubmit;
  final VoidCallback onCallHelpline;

  @override
  Widget build(final BuildContext context) {
    return Column(
      children: <Widget>[
        SizedBox(
          width: double.infinity,
          height: AppResponsive.value(52, tablet: 58),
          child: ElevatedButton(
            onPressed: onSubmit,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.employeePrimaryButton,
              foregroundColor: AppColors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  AppResponsive.value(14, tablet: 16),
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Text('Update Profile'.tr, style: Styles.employeeSubmitButton),
                Gap(AppResponsive.value(8, tablet: 10)),
                Icon(
                  Icons.check_circle_outline,
                  color: AppColors.white,
                  size: AppResponsive.value(20, tablet: 22),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
