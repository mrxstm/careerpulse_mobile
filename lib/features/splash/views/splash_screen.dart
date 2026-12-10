import 'package:material_ui/material_ui.dart';
import 'package:careerpulse_mobile/features/onboarding/views/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;

      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const OnboardingScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.center,
            end: Alignment.bottomCenter,
            colors: [
              Colors.black,
              const Color(0xFF7B5EA7).withValues(alpha: 0.50),
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 140),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Logo
                  Image.asset(
                    'assets/images/careerpulse_logo.png',
                    width: 120,
                    height: 120,
                  ),

                  const SizedBox(height: 25),

                  // App name
                  const Text(
                    'CareerPulse',
                    style: TextStyle(
                      fontFamily: 'HankenGrotesk',
                      color: Color(0xFFCCC4D1),
                      fontSize: 36,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -1.5,
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Subtitle
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 35),
                    child: Text(
                      'Unlock your career potential with editorial-grade insights and personalized pathfinding.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'HankenGrotesk',
                        color: Color(0xFF9B83B5),
                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
