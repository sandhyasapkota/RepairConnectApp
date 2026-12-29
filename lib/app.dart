import 'package:material_ui/material_ui.dart';
import 'package:repair_connect/pages/splash_screen_page.dart';
import 'package:repair_connect/theme/theme_data.dart';

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: SplashScreenPage(),
    );
  }
}
