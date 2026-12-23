import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:krishi_mart/data/controllers/common_controller.dart';
import 'package:krishi_mart/data/model/id_name_model.dart';
import 'package:krishi_mart/helpers/app_responsive.dart';
import 'package:krishi_mart/view/screens/employee/complete_employee/controller/complete_employee_profile_controller.dart';
import 'package:krishi_mart/view/screens/employee/complete_employee/widgets/employee_dropdown_field.dart';
import 'package:krishi_mart/view/screens/employee/complete_employee/widgets/employee_section_card.dart';
import 'package:krishi_mart/view/screens/employee/complete_employee/widgets/employee_text_field.dart';

class EmployeeLocationCard extends StatelessWidget {
  const EmployeeLocationCard({required this.controller, super.key});

  final CompleteEmployeeProfileController controller;

  @override
  Widget build(final BuildContext context) {
    return EmployeeSectionCard(
      icon: Icons.location_on_outlined,
      title: 'Location Details',
      subtitle: 'Field work area and address',
      child: Column(
        children: <Widget>[
          GetBuilder<CommonController>(
            builder: (final CommonController commonController) {
              return Column(
                children: <Widget>[
                  Obx(
                    () => EmployeeDropdownField<IdName>(
                      label: 'State',
                      hintText: 'Select State',
                      items: commonController.states,
                      selectedItem: controller.selectedState.value,
                      itemAsString: (final IdName item) => item.name ?? '',
                      onChanged: controller.selectState,
                    ),
                  ),
                  Gap(AppResponsive.value(14, tablet: 18)),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Expanded(
                        child: Obx(
                          () => EmployeeDropdownField<IdName>(
                            label: 'District',
                            hintText: 'Select District',
                            items: commonController.districts,
                            selectedItem: controller.selectedDistrict.value,
                            itemAsString: (final IdName item) =>
                                item.name ?? '',
                            onChanged: controller.selectDistrict,
                          ),
                        ),
                      ),
                      Gap(AppResponsive.value(12, tablet: 16)),
                      Expanded(
                        child: Obx(
                          () => EmployeeDropdownField<IdName>(
                            label: 'Taluka',
                            hintText: 'Select taluka',
                            items: commonController.talukas,
                            selectedItem: controller.selectedTaluka.value,
                            itemAsString: (final IdName item) =>
                                item.name ?? '',
                            onChanged: controller.selectTaluka,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Gap(AppResponsive.value(14, tablet: 18)),
                  Obx(
                    () => EmployeeDropdownField<IdName>(
                      label: 'Village',
                      hintText: 'Select Village',
                      items: commonController.villages,
                      selectedItem: controller.selectedVillage.value,
                      itemAsString: (final IdName item) => item.name ?? '',
                      onChanged: controller.selectVillage,
                    ),
                  ),
                ],
              );
            },
          ),
          Gap(AppResponsive.value(14, tablet: 18)),
          EmployeeTextField(
            label: 'Detailed Address',
            hintText: 'Enter full street, house no., society or office address',
            controller: controller.txtDetailedAddress,
            maxLines: 3,
            keyboardType: TextInputType.multiline,
            textCapitalization: TextCapitalization.sentences,
            textInputAction: TextInputAction.newline,
          ),
        ],
      ),
    );
  }
}
