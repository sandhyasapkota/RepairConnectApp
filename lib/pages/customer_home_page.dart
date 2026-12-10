import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:repair_connect/pages/mobile_onboarding_page.dart';


class CustomerHomePage extends StatefulWidget {
  const new({super.key});

  @override
  State<CustomerHomePage> createState() => _CustomerHomePageState();
}

class _CustomerHomePageState extends State<CustomerHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        //icons of arrow back to go back to previous page
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (context) => const MobilOnboardingPage(),
            ),
            (route) => false,
          ),
        ),
      ),
    );
  }
}
