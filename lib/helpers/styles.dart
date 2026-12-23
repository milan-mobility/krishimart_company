import 'package:flutter/material.dart';
import 'package:krishi_mart/gen/fonts.gen.dart';
import 'package:krishi_mart/helpers/app_colors.dart';
import 'package:krishi_mart/helpers/app_responsive.dart';

TextStyle interW300 = TextStyle(
  fontFamily: FontFamily.inter,
  fontWeight: FontWeight.w300,
  color: AppColors.color404943,
  fontSize: AppResponsive.font(14),
);
TextStyle interW400 = TextStyle(
  fontFamily: FontFamily.inter,
  fontWeight: FontWeight.w400,
  color: AppColors.color404943,
  fontSize: AppResponsive.font(14),
);

TextStyle interW500 = TextStyle(
  fontFamily: FontFamily.inter,
  fontWeight: FontWeight.w500,
  fontSize: AppResponsive.font(14),
  color: AppColors.color404943,
);
TextStyle interW600 = TextStyle(
  fontFamily: FontFamily.inter,
  fontWeight: FontWeight.w600,
  fontSize: AppResponsive.font(14),
  color: AppColors.color404943,
);

TextStyle interW700 = TextStyle(
  fontFamily: FontFamily.inter,
  fontWeight: FontWeight.w700,
  fontSize: AppResponsive.font(14),
  color: AppColors.color404943,
);

TextStyle interW800 = TextStyle(
  fontFamily: FontFamily.inter,
  fontWeight: FontWeight.w800,
  fontSize: AppResponsive.font(14),
  color: AppColors.color404943,
);
TextStyle interW900 = TextStyle(
  fontFamily: FontFamily.inter,
  fontWeight: FontWeight.w900,
  fontSize: AppResponsive.font(14),
  color: AppColors.color404943,
);

TextStyle userRoleTitle = interW700.copyWith(
  fontSize: AppResponsive.font(25),
  color: AppColors.themeColor,
);

TextStyle userRoleWelcome = interW700.copyWith(
  fontSize: AppResponsive.font(24),
  color: AppColors.themeColor,
);

TextStyle userRoleSubtitle = interW400.copyWith(
  fontSize: AppResponsive.font(14),
  color: AppColors.roleSubtitle,
);

TextStyle userRoleOptionTitle = interW700.copyWith(
  fontSize: AppResponsive.font(20),
);

TextStyle userRoleOptionDescription = interW400.copyWith(
  fontSize: AppResponsive.font(13),
  color: AppColors.roleSubtitle,
);

TextStyle userRoleBenefitTitle = interW700.copyWith(
  fontSize: AppResponsive.font(13),
  color: AppColors.color1A1A2D,
);

TextStyle userRoleBenefitDescription = interW400.copyWith(
  fontSize: AppResponsive.font(10),
  color: AppColors.roleSubtitle,
);

TextStyle companyProfileSectionTitle = interW700.copyWith(
  fontSize: AppResponsive.font(16),
  color: AppColors.themeColor,
);

TextStyle companyProfileFieldLabel = interW600.copyWith(
  fontSize: AppResponsive.font(11),
  color: AppColors.color191C1C,
);

TextStyle companyProfileHint = interW400.copyWith(
  fontSize: AppResponsive.font(12),
  color: AppColors.formHint,
);

TextStyle companyProfileCategoryTitle = interW600.copyWith(
  fontSize: AppResponsive.font(10),
  color: AppColors.color191C1C,
);

TextStyle companyProfileUploadTitle = interW600.copyWith(
  fontSize: AppResponsive.font(13),
  color: AppColors.color2D5A27,
);

TextStyle companyProfileUploadDescription = interW400.copyWith(
  fontSize: AppResponsive.font(10),
  color: AppColors.formHint,
);

TextStyle productFormTitle = interW700.copyWith(
  fontSize: AppResponsive.font(20),
  color: AppColors.color1A1A2D,
);

TextStyle youtubePreviewTitle = interW600.copyWith(
  fontSize: AppResponsive.font(13),
  color: AppColors.themeColor,
);

TextStyle productFieldLabel = interW600.copyWith(
  fontSize: AppResponsive.font(10),
  color: AppColors.color717973,
);

TextStyle productUploadLabel = interW600.copyWith(
  fontSize: AppResponsive.font(13),
  color: AppColors.color404943,
);

TextStyle profileTitle = interW700.copyWith(
  fontSize: AppResponsive.font(24),
  color: AppColors.themeColor,
);

TextStyle profileName = interW700.copyWith(
  fontSize: AppResponsive.font(19),
  color: AppColors.color191C1C,
);

TextStyle profileRole = interW500.copyWith(
  fontSize: AppResponsive.font(13),
  color: AppColors.color717973,
);

TextStyle profileMenuLabel = interW600.copyWith(
  fontSize: AppResponsive.font(15),
  color: AppColors.color404943,
);

TextStyle profileDestructiveMenuLabel = interW600.copyWith(
  fontSize: AppResponsive.font(15),
  color: AppColors.roleDealer,
);

abstract final class Styles {
  static TextStyle get homeTitle => interW700.copyWith(
    fontSize: AppResponsive.font(17),
    color: AppColors.themeColor,
  );

  static TextStyle get homeSectionTitle => interW700.copyWith(
    fontSize: AppResponsive.font(16),
    color: AppColors.themeColor,
  );

  static TextStyle get homeProductTitle => interW700.copyWith(
    fontSize: AppResponsive.font(14),
    color: AppColors.themeColor,
  );

  static TextStyle get homeBody => interW400.copyWith(
    fontSize: AppResponsive.font(13),
    color: AppColors.homeMuted,
  );

  static TextStyle get homeProductCompany => interW700.copyWith(
    fontSize: AppResponsive.font(14),
    color: AppColors.themeColor,
  );

  static TextStyle get homeProductName => interW700.copyWith(
    fontSize: AppResponsive.font(16),
    color: AppColors.color191C1C,
  );

  static TextStyle get homeProductDescription => interW400.copyWith(
    fontSize: AppResponsive.font(12),
    color: AppColors.color404943,
    height: 1.35,
  );

  static TextStyle get homeProductBadge => interW500.copyWith(
    fontSize: AppResponsive.font(10),
    color: AppColors.color1F6D1A,
  );

  static TextStyle get relatedProductTitle => interW700.copyWith(
    fontSize: AppResponsive.font(16),
    color: AppColors.color1A1A2D,
  );

  static TextStyle get relatedProductAction => interW500.copyWith(
    fontSize: AppResponsive.font(14),
    color: AppColors.white,
  );

  static TextStyle get productDetailHeader => interW700.copyWith(
    fontSize: AppResponsive.font(22),
    color: AppColors.white,
  );

  static TextStyle get productDetailName => interW700.copyWith(
    fontSize: AppResponsive.font(22),
    color: AppColors.themeColor,
  );

  static TextStyle get productDetailFactLabel => interW400.copyWith(
    fontSize: AppResponsive.font(12),
    color: AppColors.color404943,
  );

  static TextStyle get productDetailFactValue => interW700.copyWith(
    fontSize: AppResponsive.font(16),
    color: AppColors.themeColor,
  );

  static TextStyle get productDetailCardTitle => interW700.copyWith(
    fontSize: AppResponsive.font(16),
    color: AppColors.themeColor,
  );

  static TextStyle get productDetailBody => interW400.copyWith(
    fontSize: AppResponsive.font(14),
    color: AppColors.color404943,
  );

  static TextStyle get reelProductTitle => interW700.copyWith(
    fontSize: AppResponsive.font(20),
    color: AppColors.white,
  );

  static TextStyle get reelCompanyName => interW500.copyWith(
    fontSize: AppResponsive.font(14),
    color: AppColors.white,
  );

  static TextStyle get reelControlText => interW500.copyWith(
    fontSize: AppResponsive.font(12),
    color: AppColors.white,
  );

  static TextStyle get employeeAppBarTitle => interW700.copyWith(
    fontSize: AppResponsive.font(19),
    color: AppColors.employeePrimaryButton,
  );

  static TextStyle get employeeAppBarSubtitle => interW500.copyWith(
    fontSize: AppResponsive.font(12),
    color: AppColors.color404943,
  );

  static TextStyle get employeeBadgeText => interW600.copyWith(
    fontSize: AppResponsive.font(11),
    color: AppColors.employeePrimaryButton,
  );

  static TextStyle get employeeRequiredMeta => interW500.copyWith(
    fontSize: AppResponsive.font(11),
    color: AppColors.roleSubtitle,
  );

  static TextStyle get employeePageTitle => interW700.copyWith(
    fontSize: AppResponsive.font(24),
    color: AppColors.color191C1C,
  );

  static TextStyle get employeePageSubtitle => interW400.copyWith(
    fontSize: AppResponsive.font(13),
    color: AppColors.roleSubtitle,
    height: 1.4,
  );

  static TextStyle get employeePhotoTitle => interW700.copyWith(
    fontSize: AppResponsive.font(13),
    color: AppColors.employeePrimaryButton,
  );

  static TextStyle get employeePhotoSubtitle => interW400.copyWith(
    fontSize: AppResponsive.font(11),
    color: AppColors.roleSubtitle,
  );

  static TextStyle get employeeSectionTitle => interW700.copyWith(
    fontSize: AppResponsive.font(16),
    color: AppColors.color191C1C,
  );

  static TextStyle get employeeSectionSubtitle => interW400.copyWith(
    fontSize: AppResponsive.font(12),
    color: AppColors.roleSubtitle,
  );

  static TextStyle get employeeFieldLabel => interW600.copyWith(
    fontSize: AppResponsive.font(12),
    color: AppColors.color191C1C,
  );

  static TextStyle get employeeFieldInput => interW400.copyWith(
    fontSize: AppResponsive.font(14),
    color: AppColors.color191C1C,
  );

  static TextStyle get employeeFieldHint => interW400.copyWith(
    fontSize: AppResponsive.font(13),
    color: AppColors.formHint,
  );

  static TextStyle get employeeFieldHelper => interW400.copyWith(
    fontSize: AppResponsive.font(11),
    color: AppColors.roleSubtitle,
  );

  static TextStyle get employeeOptionalBadge => interW500.copyWith(
    fontSize: AppResponsive.font(11),
    color: AppColors.roleSubtitle,
  );

  static TextStyle get employeeInfoBannerText => interW400.copyWith(
    fontSize: AppResponsive.font(12),
    color: AppColors.color404943,
    height: 1.4,
  );

  static TextStyle get employeeSubmitButton => interW700.copyWith(
    fontSize: AppResponsive.font(16),
    color: AppColors.white,
  );

  static TextStyle get employeeFooterText => interW400.copyWith(
    fontSize: AppResponsive.font(12),
    color: AppColors.roleSubtitle,
  );

  static TextStyle get employeeFooterPhone => interW700.copyWith(
    fontSize: AppResponsive.font(12),
    color: AppColors.employeePrimaryButton,
  );

  static TextStyle get employeePhonePrefix => interW600.copyWith(
    fontSize: AppResponsive.font(13),
    color: AppColors.color191C1C,
  );

  static TextStyle get employeeDropdownItem => interW500.copyWith(
    fontSize: AppResponsive.font(14),
    color: AppColors.color191C1C,
  );
}
