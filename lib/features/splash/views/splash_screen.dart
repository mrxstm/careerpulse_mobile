import 'package:careerpulse_mobile/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';
import 'package:careerpulse_mobile/features/onboarding/views/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin{
  late final AnimationController _controller;
  late final Animation<double> _subtitleAnimation;
  late final Animation<double> _logoAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _subtitleAnimation = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
    );


    _logoAnimation = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.6, 1.0, curve: Curves.easeOut),
    );

    _controller.forward();

    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const OnboardingScreen()),
      );
    });
  }

 @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.center,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.background,
              AppColors.secondary.withValues(alpha: 0.50),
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
                    FadeTransition(
                      opacity: _logoAnimation,
                      child: Image.asset(
                        'assets/images/careerpulse_logo.png',
                        width: 120,
                        height: 120,
                      ),
                    ),

                    const SizedBox(height: 25),

                    // App name 
                    const Text(
                      'CareerPulse',
                      style: TextStyle(
                        fontFamily: 'HankenGrotesk',
                        color: AppColors.textSecondary,
                        fontSize: 36,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -1.5,
                      ),
                    ),

                    const SizedBox(height: 18),

                    // Subtitle 
                    FadeTransition(
                      opacity: _subtitleAnimation,
                      child: const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 35),
                        child: Text(
                          'Unlock your career potential with editorial-grade insights and personalized pathfinding.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'HankenGrotesk',
                            color: AppColors.secondary,
                            fontSize: 14,
                            height: 1.5,
                          ),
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