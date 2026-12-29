import 'package:material_ui/material_ui.dart';
import 'package:repair_connect/theme/theme_data.dart';

class MobileOnboardingFrame extends StatelessWidget {
  const MobileOnboardingFrame({
    super.key,
    required this.appBarTitle,
    required this.step,
    required this.story,
    required this.headline,
    required this.description,
    required this.primaryLabel,
    required this.onPrimary,
    this.onBack,
    this.secondaryLabel,
    this.onSecondary,
  });

  final String appBarTitle;
  final int step;
  final Widget story;
  final String headline;
  final String description;
  final String primaryLabel;
  final VoidCallback onPrimary;
  final VoidCallback? onBack;
  final String? secondaryLabel;
  final VoidCallback? onSecondary;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        toolbarHeight: 64,
        titleSpacing: 20,
        automaticallyImplyLeading: false,
        leading: onBack == null
            ? null
            : IconButton(
                tooltip: 'Back',
                onPressed: onBack,
                icon: const Icon(Icons.arrow_back, color: AppColors.navy),
              ),
        title: Text(appBarTitle),
      ),
      body: SafeArea(
        top: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final contentHeight = constraints.maxHeight > 40
                ? constraints.maxHeight - 40
                : 0.0;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: contentHeight),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const OnboardingBrand(),
                    const SizedBox(height: 20),
                    story,
                    const SizedBox(height: 20),
                    Text(
                      headline,
                      style: const TextStyle(
                        color: AppColors.navy,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      description,
                      style: const TextStyle(
                        color: AppColors.secondaryText,
                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 20),
                    OnboardingProgress(step: step),
                    const SizedBox(height: 20),
                    SizedBox(
                      height: 48,
                      child: FilledButton(
                        onPressed: onPrimary,
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: AppColors.surface,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(horizontal: 18),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          textStyle: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        child: Text(primaryLabel),
                      ),
                    ),
                    if (secondaryLabel != null && onSecondary != null) ...[
                      const SizedBox(height: 20),
                      SizedBox(
                        height: 48,
                        child: OutlinedButton(
                          onPressed: onSecondary,
                          style: OutlinedButton.styleFrom(
                            backgroundColor: AppColors.surface,
                            foregroundColor: AppColors.primary,
                            side: const BorderSide(color: AppColors.border),
                            padding: const EdgeInsets.symmetric(horizontal: 18),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            textStyle: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          child: Text(secondaryLabel!),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class OnboardingBrand extends StatelessWidget {
  const OnboardingBrand({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset('assets/images/logo.png', width: 36, height: 36),
        const SizedBox(width: 9),
        const Expanded(
          child: Text(
            'RepairConnect',
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: AppColors.navy,
              fontSize: 21,
              fontWeight: FontWeight.bold,
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }
}

class OnboardingProgress extends StatelessWidget {
  const OnboardingProgress({super.key, required this.step});

  final int step;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 16,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (var index = 1; index <= 3; index++) ...[
            if (index > 1) const SizedBox(width: 8),
            Container(
              width: index == step ? 18 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: index == step
                    ? AppColors.primary
                    : AppColors.progressTrack,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ],
          const SizedBox(width: 8),
          Text(
            '$step of 3',
            style: const TextStyle(
              color: AppColors.secondaryText,
              fontSize: 12,
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }
}

class OnboardingBenefitCaption extends StatelessWidget {
  const OnboardingBenefitCaption({
    super.key,
    required this.icon,
    required this.text,
  });

  final Widget icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: double.infinity,
      color: AppColors.navy,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Row(
        children: [
          icon,
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: AppColors.surface,
                fontSize: 13,
                height: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
