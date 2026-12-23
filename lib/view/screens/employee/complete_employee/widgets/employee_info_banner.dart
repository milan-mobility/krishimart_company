import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:krishi_mart/helpers/app_colors.dart';
import 'package:krishi_mart/helpers/app_responsive.dart';
import 'package:krishi_mart/helpers/styles.dart';

class EmployeeInfoBanner extends StatelessWidget {
  const EmployeeInfoBanner({super.key});

  @override
  Widget build(final BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: AppResponsive.value(14, tablet: 18),
        vertical: AppResponsive.value(12, tablet: 14),
      ),
      decoration: BoxDecoration(
        color: AppColors.employeeInfoBannerBg,
        borderRadius: BorderRadius.circular(
          AppResponsive.value(12, tablet: 14),
        ),
        border: Border.all(color: AppColors.employeeInfoBannerBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(
            Icons.verified_user_outlined,
            color: AppColors.color404943,
            size: AppResponsive.value(20, tablet: 22),
          ),
          Gap(AppResponsive.value(10, tablet: 12)),
          Expanded(
            child: Text(
              'Your profile will be automatically activated after company admin verification. Entering accurate information is mandatory.'
                  .tr,
              style: Styles.employeeInfoBannerText,
            ),
          ),
        ],
      ),
    );
  }
}
