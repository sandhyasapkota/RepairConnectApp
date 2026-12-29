import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:repair_connect/pages/login_page.dart';
import 'package:repair_connect/pages/signup_page.dart';
import 'package:repair_connect/theme/theme_data.dart';
import 'package:repair_connect/widgets/mobile_onboarding_widgets.dart';

class MobileOnboarding3Page extends StatelessWidget {
  const MobileOnboarding3Page({super.key});

  @override
  Widget build(BuildContext context) {
    return MobileOnboardingFrame(
      appBarTitle: 'Track your repair',
      step: 3,
      story: const _RepairTrackingStory(),
      headline: 'Follow every step.',
      description: 'See how your repair is going, from booking to completion.',
      primaryLabel: 'Get started',
      onBack: () => Navigator.of(context).maybePop(),
      onPrimary: () {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const SignupPage()),
        );
      },
      secondaryLabel: 'I already have an account',
      onSecondary: () {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const LoginPage()),
        );
      },
    );
  }
}

class _RepairTrackingStory extends StatelessWidget {
  const _RepairTrackingStory();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Column(
        children: [
          Container(
            height: 240,
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColors.quoteSurface, Color(0xFFDCEAFF)],
              ),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Center(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  border: Border.all(color: AppColors.border),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(
                      color: AppColors.quoteShadow,
                      blurRadius: 16,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _RepairStatusChip(),
                        DecoratedBox(
                          decoration: BoxDecoration(
                            color: AppColors.selectedSurface,
                            shape: BoxShape.circle,
                          ),
                          child: SizedBox(
                            width: 36,
                            height: 36,
                            child: Icon(
                              Icons.handyman_rounded,
                              color: AppColors.primary,
                              size: 19,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Dell Inspiron 15',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: AppColors.fieldText,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        height: 1.4,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Charging port replacement',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: AppColors.secondaryText,
                        fontSize: 13,
                        height: 1.5,
                      ),
                    ),
                    SizedBox(height: 6),
                    _RepairProgressBar(),
                    SizedBox(height: 6),
                    Text(
                      'Step 5 of 6 · Repair underway',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        height: 1.5,
                      ),
                    ),
                    SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(
                          Icons.schedule_rounded,
                          color: AppColors.secondaryText,
                          size: 16,
                        ),
                        SizedBox(width: 5),
                        Expanded(
                          child: Text(
                            'Estimated completion: today by 12:00',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: AppColors.secondaryText,
                              fontSize: 13,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          OnboardingBenefitCaption(
            icon: SvgPicture.asset(
              'assets/icons/onboarding_bell.svg',
              width: 22,
              height: 22,
            ),
            text: 'Know what’s happening with your repair.',
          ),
        ],
      ),
    );
  }
}

class _RepairStatusChip extends StatelessWidget {
  const _RepairStatusChip();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.selectedSurface,
        borderRadius: BorderRadius.circular(6),
      ),
      child: const Text(
        'In progress',
        style: TextStyle(
          color: AppColors.primary,
          fontSize: 12,
          fontWeight: FontWeight.w600,
          height: 1.5,
        ),
      ),
    );
  }
}

class _RepairProgressBar extends StatelessWidget {
  const _RepairProgressBar();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var index = 0; index < 6; index++) ...[
          if (index > 0) const SizedBox(width: 5),
          Expanded(
            child: Container(
              height: 6,
              decoration: BoxDecoration(
                color: index < 5 ? AppColors.primary : AppColors.border,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
