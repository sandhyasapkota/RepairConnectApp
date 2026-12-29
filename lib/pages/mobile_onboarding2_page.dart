import 'package:material_ui/material_ui.dart';
import 'package:repair_connect/pages/mobile_onboarding3_page.dart';
import 'package:repair_connect/theme/theme_data.dart';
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
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColors.quoteSurface, Color(0xFFDCEAFF)],
              ),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'EXAMPLE QUOTES',
                  style: TextStyle(
                    color: AppColors.quoteAccent,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Dell Inspiron 15 · Not charging',
                  style: TextStyle(
                    color: AppColors.navy,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const _QuoteCard(
                  technician: 'Suman',
                  warranty: '30-day warranty',
                  price: 'NPR 4,500',
                  emphasizedPrice: true,
                ),
                const SizedBox(height: 8),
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
      height: emphasizedPrice ? 72 : 61,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.quoteBorder),
        borderRadius: BorderRadius.circular(14),
        boxShadow: emphasizedPrice
            ? const [
                BoxShadow(
                  color: AppColors.quoteShadow,
                  blurRadius: 12,
                  offset: Offset(0, 3),
                ),
              ]
            : null,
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
                    color: AppColors.navy,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  warranty,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.secondaryText,
                    fontSize: 12,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          if (emphasizedPrice)
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  price,
                  style: const TextStyle(
                    color: AppColors.quoteAccent,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 3),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 7,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEAF7F0),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: const Text(
                    'BEST VALUE',
                    style: TextStyle(
                      color: AppColors.success,
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
              ],
            )
          else
            Text(
              price,
              style: const TextStyle(
                color: AppColors.navy,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
        ],
      ),
    );
  }
}
