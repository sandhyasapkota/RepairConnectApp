import 'package:material_ui/material_ui.dart';
import 'package:repair_connect/pages/mobile_onboarding1_page.dart';
import 'package:repair_connect/theme/theme_data.dart';

class SplashScreenPage extends StatefulWidget {
  const SplashScreenPage({super.key});

  @override
  State<SplashScreenPage> createState() => _SplashScreenPageState();
}

class _SplashScreenPageState extends State<SplashScreenPage> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const MobileOnboarding1Page()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.splashBackground,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const _SplashScreenArt(),
              const SizedBox(height: 28),
              // Brand row: small blue rounded square + "RepairConnect"
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: AppColors.splashBlue,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Image.asset(
                      'assets/images/logo.png',
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'RepairConnect',
                    style: TextStyle(
                      color: AppColors.surface,
                      fontSize: 22,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.2,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Text(
                'Find. Repair. Connect.',
                style: TextStyle(
                  color: AppColors.splashText,
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'Trusted hands. Local expertise.\nA better way to repair in Nepal.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.splashMutedText,
                  fontSize: 13.5,
                  height: 1.45,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SplashScreenArt extends StatelessWidget {
  const _SplashScreenArt();

  static const double _boxSize = 270;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: _boxSize,
      height: _boxSize,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 256,
            height: 256,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.splashRing.withValues(alpha: 0.45),
              border: Border.all(color: AppColors.splashRingBorder, width: 1.2),
            ),
          ),
          Container(
            width: 196,
            height: 196,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.splashInnerRing.withValues(alpha: 0.55),
              border: Border.all(
                color: AppColors.splashInnerRingBorder,
                width: 1.2,
              ),
            ),
          ),
          Positioned(
            top: 52,
            left: 34,
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.splashIconSurface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.splashIconBorder, width: 1),
              ),
              child: const Icon(
                Icons.smartphone_rounded,
                color: AppColors.splashIcon,
                size: 20,
              ),
            ),
          ),
          Positioned(
            bottom: 44,
            right: 30,
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.success,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.25),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(
                Icons.verified_user_outlined,
                color: AppColors.surface,
                size: 22,
              ),
            ),
          ),
          Container(
            width: 96,
            height: 96,
            decoration: BoxDecoration(
              color: AppColors.splashBlue,
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: AppColors.splashBlue.withValues(alpha: 0.35),
                  blurRadius: 24,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: const Icon(Icons.build, color: AppColors.surface, size: 42),
          ),
        ],
      ),
    );
  }
}
