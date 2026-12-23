import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:krishi_mart/helpers/app_colors.dart';
import 'package:krishi_mart/helpers/app_responsive.dart';
import 'package:krishi_mart/helpers/styles.dart';

class EmployeeTextField extends StatelessWidget {
  const EmployeeTextField({
    required this.label,
    required this.hintText,
    required this.controller,
    this.isRequired = false,
    this.helperText,
    this.suffixIcon,
    this.prefixWidget,
    this.keyboardType = TextInputType.text,
    this.textCapitalization = TextCapitalization.none,
    this.maxLines = 1,
    this.maxLength,
    this.inputFormatters,
    this.additionalValidator,
    this.textInputAction = TextInputAction.next,
    super.key,
  });

  final String label;
  final String hintText;
  final TextEditingController controller;
  final bool isRequired;
  final String? helperText;
  final IconData? suffixIcon;
  final Widget? prefixWidget;
  final TextInputType keyboardType;
  final TextCapitalization textCapitalization;
  final int maxLines;
  final int? maxLength;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(String? value)? additionalValidator;
  final TextInputAction textInputAction;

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
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          textCapitalization: textCapitalization,
          textInputAction: textInputAction,
          maxLines: maxLines,
          maxLength: maxLength,
          inputFormatters: inputFormatters,
          style: Styles.employeeFieldInput,
          validator: isRequired || additionalValidator != null
              ? (final String? value) {
                  if (isRequired && (value?.trim().isEmpty ?? true)) {
                    return 'This field is required'.tr;
                  }
                  return additionalValidator?.call(value);
                }
              : null,
          decoration: InputDecoration(
            counterText: '',
            hintText: hintText.tr,
            hintStyle: Styles.employeeFieldHint,
            filled: true,
            fillColor: AppColors.white,
            prefixIcon: prefixWidget,
            prefixIconConstraints: prefixWidget != null
                ? const BoxConstraints(minWidth: 0, minHeight: 0)
                : null,
            suffixIcon: suffixIcon != null
                ? Icon(
                    suffixIcon,
                    color: AppColors.employeeIconMuted,
                    size: AppResponsive.value(20, tablet: 22),
                  )
                : null,
            contentPadding: EdgeInsets.symmetric(
              horizontal: AppResponsive.value(14, tablet: 16),
              vertical: AppResponsive.value(maxLines > 1 ? 14 : 13, tablet: 16),
            ),
            border: OutlineInputBorder(
              borderRadius: borderRadius,
              borderSide: const BorderSide(color: AppColors.formBorder),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: borderRadius,
              borderSide: const BorderSide(color: AppColors.formBorder),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: borderRadius,
              borderSide: const BorderSide(
                color: AppColors.employeePrimaryButton,
                width: 1.4,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: borderRadius,
              borderSide: const BorderSide(color: AppColors.roleDealer),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: borderRadius,
              borderSide: const BorderSide(
                color: AppColors.roleDealer,
                width: 1.4,
              ),
            ),
          ),
        ),
        if (helperText != null) ...<Widget>[
          Gap(AppResponsive.value(5, tablet: 6)),
          Text(helperText!.tr, style: Styles.employeeFieldHelper),
        ],
      ],
    );
  }
}
