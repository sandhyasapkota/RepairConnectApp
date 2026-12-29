import 'package:material_ui/material_ui.dart';
import 'package:repair_connect/theme/theme_data.dart';

enum AppButtonVariant { primary, secondary }

class AppButtonWidget extends StatelessWidget {
  const AppButtonWidget({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.width = double.infinity,
    this.height = 48,
    this.horizontalPadding = 18,
    this.borderRadius = 10,
    this.primaryColor = AppColors.primary,
    this.borderColor = AppColors.border,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final double width;
  final double height;
  final double horizontalPadding;
  final double borderRadius;
  final Color primaryColor;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(borderRadius),
    );
    final padding = EdgeInsets.symmetric(horizontal: horizontalPadding);
    final text = Text(
      label,
      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
    );

    return SizedBox(
      width: width,
      height: height,
      child: variant == AppButtonVariant.primary
          ? FilledButton(
              onPressed: onPressed,
              style: FilledButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: AppColors.surface,
                disabledBackgroundColor: primaryColor,
                disabledForegroundColor: AppColors.surface,
                elevation: 0,
                padding: padding,
                shape: shape,
              ),
              child: text,
            )
          : OutlinedButton(
              onPressed: onPressed,
              style: OutlinedButton.styleFrom(
                backgroundColor: AppColors.surface,
                foregroundColor: primaryColor,
                disabledForegroundColor: primaryColor,
                side: BorderSide(color: borderColor),
                padding: padding,
                shape: shape,
              ),
              child: text,
            ),
    );
  }
}
