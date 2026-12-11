import 'package:material_ui/material_ui.dart';
import 'package:repair_connect/pages/mobile_onboarding2_page.dart';
import 'package:repair_connect/widgets/mobile_onboarding_widgets.dart';

class MobileOnboarding1Page extends StatelessWidget {
  const MobileOnboarding1Page({super.key});

  @override
  Widget build(BuildContext context) {
    return MobileOnboardingFrame(
      appBarTitle: 'Welcome',
      step: 1,
      story: const _LocalRepairStory(),
      headline: 'A clearer way to repair.',
      description:
          'Find trusted technicians near you when something needs fixing.',
      primaryLabel: 'Next',
      onPrimary: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => const MobileOnboarding2Page(),
          ),
        );
      },
    );
  }
}

class _LocalRepairStory extends StatelessWidget {
  const _LocalRepairStory();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            height: 240,
            child: Image.asset(
              'assets/images/local_expertise.png',
              fit: BoxFit.cover,
            ),
          ),
          const OnboardingBenefitCaption(
            icon: Image(
              image: AssetImage('assets/icons/shield_check.png'),
              width: 22,
              height: 22,
            ),
            text: 'Local expertise. Verified in Nepal.',
          ),
        ],
      ),
    );
  }
}
