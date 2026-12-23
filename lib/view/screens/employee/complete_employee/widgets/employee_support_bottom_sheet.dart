import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:krishi_mart/helpers/app_colors.dart';
import 'package:krishi_mart/helpers/app_responsive.dart';
import 'package:krishi_mart/helpers/styles.dart';
import 'package:krishi_mart/utils/app_constants.dart';
import 'package:krishi_mart/view/base/bottom_sheet_drag_line.dart';

class EmployeeSupportBottomSheet extends StatelessWidget {
  const EmployeeSupportBottomSheet({
    required this.onCallPressed,
    required this.onEmailPressed,
    super.key,
  });

  final VoidCallback onCallPressed;
  final VoidCallback onEmailPressed;

  static void show({
    required final VoidCallback onCallPressed,
    required final VoidCallback onEmailPressed,
  }) {
    Get.bottomSheet<void>(
      EmployeeSupportBottomSheet(
        onCallPressed: onCallPressed,
        onEmailPressed: onEmailPressed,
      ),
      isScrollControlled: true,
    );
  }

  @override
  Widget build(final BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.fromLTRB(
          AppResponsive.value(20, tablet: 28),
          AppResponsive.value(12, tablet: 16),
          AppResponsive.value(20, tablet: 28),
          AppResponsive.value(24, tablet: 28),
        ),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppResponsive.value(22, tablet: 26)),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const BottomSheetDragLine(),
            Gap(AppResponsive.value(16, tablet: 20)),
            Text('Registration Support'.tr, style: Styles.employeeSectionTitle),
            Gap(AppResponsive.value(16, tablet: 20)),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Container(
                width: AppResponsive.value(42, tablet: 48),
                height: AppResponsive.value(42, tablet: 48),
                decoration: BoxDecoration(
                  color: AppColors.employeeBadgeBackground,
                  borderRadius: BorderRadius.circular(
                    AppResponsive.value(10, tablet: 12),
                  ),
                ),
                child: const Icon(
                  Icons.call_outlined,
                  color: AppColors.employeePrimaryButton,
                ),
              ),
              title: Text('Call Helpline'.tr, style: Styles.employeeFieldLabel),
              subtitle: Text(
                AppConstants.supportHelpline,
                style: Styles.employeeSectionSubtitle,
              ),
              onTap: () {
                Get.back();
                onCallPressed();
              },
            ),
            const Divider(height: 1, color: AppColors.employeeInfoBannerBorder),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Container(
                width: AppResponsive.value(42, tablet: 48),
                height: AppResponsive.value(42, tablet: 48),
                decoration: BoxDecoration(
                  color: AppColors.employeeBadgeBackground,
                  borderRadius: BorderRadius.circular(
                    AppResponsive.value(10, tablet: 12),
                  ),
                ),
                child: const Icon(
                  Icons.mail_outline,
                  color: AppColors.employeePrimaryButton,
                ),
              ),
              title: Text('Email Support'.tr, style: Styles.employeeFieldLabel),
              subtitle: Text(
                AppConstants.supportEmail,
                style: Styles.employeeSectionSubtitle,
              ),
              onTap: () {
                Get.back();
                onEmailPressed();
              },
            ),
          ],
        ),
      ),
    );
  }
}
