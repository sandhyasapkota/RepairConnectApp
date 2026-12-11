import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:repair_connect/pages/login_page.dart';
import 'package:repair_connect/pages/signup_page.dart';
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
            color: const Color(0xFFE8F1FF),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Center(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: const Color(0xFFE4EAF2)),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x05102542),
                      blurRadius: 16,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _RepairStatusChip(),
                    SizedBox(height: 9),
                    Text(
                      'Dell Inspiron 15',
                      style: TextStyle(
                        color: Color(0xFF142B49),
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        height: 1.4,
                      ),
                    ),
                    SizedBox(height: 9),
                    Text(
                      'Charging port replacement',
                      style: TextStyle(
                        color: onboardingSecondaryText,
                        fontSize: 13,
                        height: 1.5,
                      ),
                    ),
                    SizedBox(height: 9),
                    _RepairProgressBar(),
                    SizedBox(height: 9),
                    Text(
                      'Step 5 of 6 · Repair underway',
                      style: TextStyle(
                        color: onboardingBlue,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        height: 1.5,
                      ),
                    ),
                    SizedBox(height: 9),
                    Text(
                      'Estimated completion: today by 12:00',
                      style: TextStyle(
                        color: onboardingSecondaryText,
                        fontSize: 13,
                        height: 1.5,
                      ),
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
        color: const Color(0xFFEDF4FF),
        borderRadius: BorderRadius.circular(6),
      ),
      child: const Text(
        'In progress',
        style: TextStyle(
          color: onboardingBlue,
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
                color: index < 5 ? onboardingBlue : const Color(0xFFE4EAF2),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
