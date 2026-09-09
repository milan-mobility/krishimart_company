import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:krishi_mart/gen/assets.gen.dart';
import 'package:krishi_mart/helpers/app_responsive.dart';
import 'package:krishi_mart/helpers/styles.dart';
import 'package:krishi_mart/view/screens/company/complete_profile/controller/complete_company_profile_controller.dart';
import 'package:krishi_mart/view/screens/company/complete_profile/widgets/company_category_tile.dart';
import 'package:krishi_mart/view/screens/company/complete_profile/widgets/company_profile_section_card.dart';

class CompanyBusinessCategorySection extends StatelessWidget {
  const CompanyBusinessCategorySection({required this.controller, super.key});

  final CompleteCompanyProfileController controller;

  @override
  Widget build(final BuildContext context) {
    return CompanyProfileSectionCard(
      title: 'Business Category',
      iconAsset: Assets.png.icBusinessForm.path,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            'Select Business Category *'.tr,
            style: companyProfileFieldLabel,
          ),
          Gap(AppResponsive.value(9, tablet: 12)),
          SizedBox(
            height: AppResponsive.value(140, tablet: 160),
            child: GridView.builder(
              scrollDirection: Axis.horizontal,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisExtent: AppResponsive.value(108, tablet: 126),
                mainAxisSpacing: AppResponsive.value(6, tablet: 8),
                crossAxisSpacing: AppResponsive.value(8, tablet: 10),
              ),
              itemCount: controller.commonController.categories.length,
              itemBuilder: (final BuildContext context, final int index) {
                final category = controller.commonController.categories[index];
                return CompanyCategoryTile(
                  title: category.name ?? '',
                  imageUrl: category.image,
                  isSelected: controller.isCategorySelected(category),
                  onTap: () => controller.toggleCategory(category),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
