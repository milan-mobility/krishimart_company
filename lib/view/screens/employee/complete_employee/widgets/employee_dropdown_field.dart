import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:krishi_mart/helpers/app_colors.dart';
import 'package:krishi_mart/helpers/app_responsive.dart';
import 'package:krishi_mart/helpers/styles.dart';

class EmployeeDropdownField<T> extends StatelessWidget {
  const EmployeeDropdownField({
    required this.label,
    required this.hintText,
    required this.items,
    required this.selectedItem,
    required this.itemAsString,
    required this.onChanged,
    this.isRequired = true,
    this.showSearchBox = true,
    this.enabled = true,
    super.key,
  });

  final String label;
  final String hintText;
  final List<T> items;
  final T? selectedItem;
  final String Function(T item) itemAsString;
  final ValueChanged<T?> onChanged;
  final bool isRequired;
  final bool showSearchBox;
  final bool enabled;

  @override
  Widget build(final BuildContext context) {
    final BorderRadius borderRadius = BorderRadius.circular(
      AppResponsive.value(12, tablet: 14),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        RichText(
          text: TextSpan(
            text: label.tr,
            style: Styles.employeeFieldLabel,
            children: isRequired
                ? <InlineSpan>[
                    TextSpan(
                      text: ' *',
                      style: Styles.employeeFieldLabel.copyWith(
                        color: AppColors.roleDealer,
                      ),
                    ),
                  ]
                : null,
          ),
        ),
        Gap(AppResponsive.value(7, tablet: 9)),
        Container(
          height: AppResponsive.value(50, tablet: 54),
          padding: EdgeInsets.only(
            left: AppResponsive.value(14, tablet: 16),
            right: AppResponsive.value(6, tablet: 8),
          ),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: borderRadius,
            border: Border.all(color: AppColors.formBorder),
          ),
          child: DropdownSearch<T>(
            items: items,
            enabled: enabled,
            selectedItem: selectedItem,
            itemAsString: itemAsString,
            onChanged: onChanged,
            dropdownButtonProps: DropdownButtonProps(
              icon: Icon(
                Icons.keyboard_arrow_down_rounded,
                color: AppColors.employeeIconMuted,
                size: AppResponsive.value(22, tablet: 24),
              ),
            ),
            dropdownDecoratorProps: const DropDownDecoratorProps(
              textAlignVertical: TextAlignVertical.center,
              dropdownSearchDecoration: InputDecoration(
                isDense: true,
                contentPadding: EdgeInsets.zero,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
              ),
            ),
            dropdownBuilder: (final BuildContext context, final T? item) {
              return Text(
                item == null ? hintText.tr : itemAsString(item),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: item == null
                    ? Styles.employeeFieldHint
                    : Styles.employeeFieldInput,
              );
            },
            popupProps: PopupProps<T>.modalBottomSheet(
              onDismissed: () => FocusScope.of(context).unfocus(),
              showSearchBox: showSearchBox,
              searchDelay: const Duration(milliseconds: 100),
              itemBuilder:
                  (
                    final BuildContext context,
                    final T item,
                    final bool isSelected,
                  ) {
                    return Container(
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: AppColors.employeeInfoBannerBorder,
                          ),
                        ),
                      ),
                      child: ListTile(
                        title: Text(
                          itemAsString(item),
                          style: Styles.employeeDropdownItem,
                        ),
                        tileColor: isSelected
                            ? AppColors.employeeBadgeBackground
                            : AppColors.white,
                      ),
                    );
                  },
              searchFieldProps: TextFieldProps(
                padding: EdgeInsets.symmetric(
                  vertical: AppResponsive.value(16, tablet: 20),
                  horizontal: AppResponsive.value(16, tablet: 20),
                ),
                style: Styles.employeeFieldInput,
                decoration: InputDecoration(
                  hintText: 'Search'.tr,
                  hintStyle: Styles.employeeFieldHint,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: borderRadius,
                    borderSide: const BorderSide(color: AppColors.formBorder),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: borderRadius,
                    borderSide: const BorderSide(
                      color: AppColors.employeePrimaryButton,
                    ),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: borderRadius,
                    borderSide: const BorderSide(color: AppColors.formBorder),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
