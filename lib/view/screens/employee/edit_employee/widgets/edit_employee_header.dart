import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:krishi_mart/helpers/app_colors.dart';
import 'package:krishi_mart/helpers/app_responsive.dart';
import 'package:krishi_mart/helpers/styles.dart';

class EditEmployeeHeader extends StatelessWidget {
  const EditEmployeeHeader({super.key});

  @override
  Widget build(final BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppResponsive.value(10, tablet: 12),
            vertical: AppResponsive.value(5, tablet: 6),
          ),
          decoration: BoxDecoration(
            color: AppColors.employeeBadgeBackground,
            borderRadius: BorderRadius.circular(
              AppResponsive.value(20, tablet: 24),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Container(
                width: AppResponsive.value(6, tablet: 7),
                height: AppResponsive.value(6, tablet: 7),
                decoration: const BoxDecoration(
                  color: AppColors.employeePrimaryButton,
                  shape: BoxShape.circle,
                ),
              ),
              Gap(AppResponsive.value(6, tablet: 8)),
              Text('Edit Profile'.tr, style: Styles.employeeBadgeText),
            ],
          ),
        ),
      ],
    );
  }
}
