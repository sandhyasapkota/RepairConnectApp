import 'package:material_ui/material_ui.dart';
import 'package:repair_connect/theme/theme_data.dart';

class AppTextFormFieldWidget extends StatelessWidget {
  const AppTextFormFieldWidget({
    super.key,
    required this.label,
    this.labelText,
    this.controller,
    this.keyboardType,
    this.obscureText = false,
    this.prefixIcon,
    this.onChanged,
    this.validator,
    this.height = 70,
    this.labelGap = 7,
    this.borderRadius = 8,
    this.labelColor = AppColors.fieldText,
    this.textColor = AppColors.fieldText,
    this.borderColor = AppColors.border,
    this.focusColor = AppColors.primary,
    this.fillColor = AppColors.surface,
  });

  final String label;
  final String? labelText;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final bool obscureText;
  final Widget? prefixIcon;
  final ValueChanged<String>? onChanged;
  final FormFieldValidator<String>? validator;
  final double height;
  final double labelGap;
  final double borderRadius;
  final Color labelColor;
  final Color textColor;
  final Color borderColor;
  final Color focusColor;
  final Color fillColor;

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(borderRadius),
      borderSide: BorderSide(color: borderColor),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: labelColor,
            fontSize: 13,
            fontWeight: FontWeight.w600,
            height: 1.5,
          ),
        ),
        SizedBox(height: labelGap),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          obscureText: obscureText,
          onChanged: onChanged,
          validator: validator,
          style: TextStyle(color: textColor, fontSize: 14, height: 1.5),
          decoration: InputDecoration(
            labelText: labelText,
            filled: true,
            fillColor: fillColor,
            contentPadding: const EdgeInsets.all(12),
            constraints: BoxConstraints(minHeight: height),
            prefixIcon: prefixIcon,
            prefixIconConstraints: prefixIcon == null
                ? null
                : BoxConstraints(minWidth: 40, minHeight: height),
            border: border,
            enabledBorder: border,
            focusedBorder: border.copyWith(
              borderSide: BorderSide(color: focusColor),
            ),
          ),
        ),
      ],
    );
  }
}
