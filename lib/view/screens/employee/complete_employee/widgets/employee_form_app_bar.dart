import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:krishi_mart/helpers/app_colors.dart';
import 'package:krishi_mart/helpers/app_responsive.dart';
import 'package:krishi_mart/helpers/styles.dart';

class EmployeeFormAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const EmployeeFormAppBar({
    required this.onBackPressed,
    required this.onHelpPressed,
    super.key,
  });

  final VoidCallback onBackPressed;
  final VoidCallback onHelpPressed;

  @override
  Widget build(final BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.white,
      surfaceTintColor: AppColors.white,
      elevation: 0,
      centerTitle: true,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(height: 1, color: AppColors.employeeInfoBannerBorder),
      ),
      leading: IconButton(
        onPressed: onBackPressed,
        icon: Icon(
          Icons.arrow_back,
          color: AppColors.employeePrimaryButton,
          size: AppResponsive.value(22, tablet: 26),
        ),
      ),
      title: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text('iFarm Connect'.tr, style: Styles.employeeAppBarTitle),
          Text(
            'Agri Employee Network'.tr,
            style: Styles.employeeAppBarSubtitle,
          ),
        ],
      ),
      actions: <Widget>[
        IconButton(
          onPressed: onHelpPressed,
          icon: Icon(
            Icons.help_outline,
            color: AppColors.employeePrimaryButton,
            size: AppResponsive.value(22, tablet: 26),
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize =>
      Size.fromHeight(AppResponsive.value(62, tablet: 70));
}
