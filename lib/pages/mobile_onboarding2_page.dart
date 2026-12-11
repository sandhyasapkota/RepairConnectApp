import 'package:material_ui/material_ui.dart';
import 'package:repair_connect/pages/mobile_onboarding3_page.dart';
import 'package:repair_connect/widgets/mobile_onboarding_widgets.dart';

class MobileOnboarding2Page extends StatelessWidget {
  const MobileOnboarding2Page({super.key});

  @override
  Widget build(BuildContext context) {
    return MobileOnboardingFrame(
      appBarTitle: 'Compare quotes',
      step: 2,
      story: const _QuoteComparisonStory(),
      headline: 'Know the cost upfront.',
      description: 'See prices and warranties before you choose a technician.',
      primaryLabel: 'Next',
      onBack: () => Navigator.of(context).maybePop(),
      onPrimary: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => const MobileOnboarding3Page(),
          ),
        );
      },
    );
  }
}

class _QuoteComparisonStory extends StatelessWidget {
  const _QuoteComparisonStory();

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
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'EXAMPLE QUOTES',
                  style: TextStyle(
                    color: Color(0xFF2457AC),
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Dell Inspiron 15 · Not charging',
                  style: TextStyle(
                    color: onboardingNavy,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                const _QuoteCard(
                  technician: 'Suman',
                  warranty: '30-day warranty',
                  price: 'NPR 4,500',
                  emphasizedPrice: true,
                ),
                const SizedBox(height: 10),
                const _QuoteCard(
                  technician: 'Another verified technician',
                  warranty: '60-day warranty',
                  price: 'NPR 5,000',
                ),
              ],
            ),
          ),
          const OnboardingBenefitCaption(
            icon: Image(
              image: AssetImage('assets/icons/shield_check.png'),
              width: 22,
              height: 22,
            ),
            text: 'Choose the quote that works for you.',
          ),
        ],
      ),
    );
  }
}

class _QuoteCard extends StatelessWidget {
  const _QuoteCard({
    required this.technician,
    required this.warranty,
    required this.price,
    this.emphasizedPrice = false,
  });

  final String technician;
  final String warranty;
  final String price;
  final bool emphasizedPrice;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 61,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFD8E4F5)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  technician,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: onboardingNavy,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  warranty,
                  style: const TextStyle(
                    color: onboardingSecondaryText,
                    fontSize: 12,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            price,
            style: TextStyle(
              color: emphasizedPrice ? const Color(0xFF2457AC) : onboardingNavy,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
