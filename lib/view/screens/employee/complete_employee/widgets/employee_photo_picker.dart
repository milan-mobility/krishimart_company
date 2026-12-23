import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:krishi_mart/helpers/app_colors.dart';
import 'package:krishi_mart/helpers/app_responsive.dart';
import 'package:krishi_mart/helpers/styles.dart';
import 'package:krishi_mart/utils/utility.dart';
import 'package:krishi_mart/view/screens/employee/complete_employee/widgets/employee_dashed_circle_painter.dart';

class EmployeePhotoPicker extends StatelessWidget {
  const EmployeePhotoPicker({
    required this.photoPath,
    required this.onTap,
    super.key,
  });

  final String photoPath;
  final VoidCallback onTap;

  @override
  Widget build(final BuildContext context) {
    final double size = AppResponsive.value(108, tablet: 124);
    final double badgeSize = AppResponsive.value(34, tablet: 40);

    return Column(
      children: <Widget>[
        GestureDetector(
          onTap: onTap,
          child: SizedBox(
            width: size,
            height: size,
            child: Stack(
              clipBehavior: Clip.none,
              children: <Widget>[
                CustomPaint(
                  size: Size(size, size),
                  painter: const EmployeeDashedCirclePainter(
                    color: AppColors.employeeAvatarBorder,
                    strokeWidth: 1.8,
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(AppResponsive.value(4, tablet: 5)),
                    child: ClipOval(
                      child: Container(
                        width: size,
                        height: size,
                        color: AppColors.employeeAvatarBackground,
                        child: photoPath.isEmpty
                            ? Icon(
                                Icons.person_outline,
                                size: AppResponsive.value(44, tablet: 52),
                                color: AppColors.employeeAvatarIcon,
                              )
                            : Utility.checkIsNetworkUrl(photoPath)
                            ? CachedNetworkImage(
                                imageUrl: photoPath,
                                fit: BoxFit.cover,
                                errorWidget: (_, _, _) => Icon(
                                  Icons.person_outline,
                                  size: AppResponsive.value(44, tablet: 52),
                                  color: AppColors.employeeAvatarIcon,
                                ),
                              )
                            : Image.file(File(photoPath), fit: BoxFit.cover),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Container(
                    width: badgeSize,
                    height: badgeSize,
                    decoration: BoxDecoration(
                      color: AppColors.employeePrimaryButton,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.white,
                        width: AppResponsive.value(2.5, tablet: 3),
                      ),
                    ),
                    child: Icon(
                      Icons.camera_alt_outlined,
                      color: AppColors.white,
                      size: AppResponsive.value(17, tablet: 20),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Gap(AppResponsive.value(10, tablet: 12)),
        Text('Upload Profile Photo'.tr, style: Styles.employeePhotoTitle),
        Gap(AppResponsive.value(2, tablet: 4)),
        Text('JPG, PNG (Max 5 MB)'.tr, style: Styles.employeePhotoSubtitle),
      ],
    );
  }
}
