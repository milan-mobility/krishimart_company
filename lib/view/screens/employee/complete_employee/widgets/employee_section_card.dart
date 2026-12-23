import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:krishi_mart/helpers/app_colors.dart';
import 'package:krishi_mart/helpers/app_responsive.dart';
import 'package:krishi_mart/helpers/styles.dart';

class EmployeeSectionCard extends StatelessWidget {
  const EmployeeSectionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.child,
    this.trailing,
    super.key,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(final BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppResponsive.value(16, tablet: 22)),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(
          AppResponsive.value(16, tablet: 20),
        ),
        border: Border.all(color: AppColors.employeeInfoBannerBorder),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Container(
                width: AppResponsive.value(38, tablet: 44),
                height: AppResponsive.value(38, tablet: 44),
                decoration: BoxDecoration(
                  color: AppColors.employeeBadgeBackground,
                  borderRadius: BorderRadius.circular(
                    AppResponsive.value(10, tablet: 12),
                  ),
                ),
                child: Icon(
                  icon,
                  color: AppColors.employeePrimaryButton,
                  size: AppResponsive.value(20, tablet: 24),
                ),
              ),
              Gap(AppResponsive.value(12, tablet: 14)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(title.tr, style: Styles.employeeSectionTitle),
                    Gap(AppResponsive.value(2, tablet: 3)),
                    Text(subtitle.tr, style: Styles.employeeSectionSubtitle),
                  ],
                ),
              ),
              if (trailing != null) ...<Widget>[
                Gap(AppResponsive.value(8, tablet: 10)),
                trailing!,
              ],
            ],
          ),
          Gap(AppResponsive.value(14, tablet: 18)),
          const Divider(height: 1, color: AppColors.employeeInfoBannerBorder),
          Gap(AppResponsive.value(16, tablet: 20)),
          child,
        ],
      ),
    );
  }
}
