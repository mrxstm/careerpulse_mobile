import 'package:careerpulse_mobile/core/theme/app_theme.dart';
import 'package:careerpulse_mobile/features/splash/views/splash_screen.dart';
import 'package:material_ui/material_ui.dart';

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const SplashScreen(),
    );
  }
}
