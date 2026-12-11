import 'package:careerpulse_mobile/core/theme/app_colors.dart';
import 'package:careerpulse_mobile/features/dashboard/views/dashboard_screen.dart';
import 'package:careerpulse_mobile/features/onboarding/widgets/onboarding_button.dart';
import 'package:careerpulse_mobile/features/onboarding/widgets/onboarding_indicator.dart';
import 'package:careerpulse_mobile/features/onboarding/widgets/onboarding_page.dart';
import 'package:careerpulse_mobile/features/onboarding/widgets/resume_illustration_card.dart';
import 'package:careerpulse_mobile/features/onboarding/widgets/roadmap_illustration_card.dart';
import 'package:careerpulse_mobile/features/onboarding/widgets/skills_illustration_card.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController(); // it lets us move the page from code (next or skip button)
  int _currentPage = 0;

  static const List<OnboardingPage> _pages = [
    OnboardingPage(
      illustration: ResumeIllustrationCard(), 
      title: "Your Resume, Analyzed.", 
      description: "Discover how well your resume matches your dream job. Get meaningful insights into your strengths and experience."
      ),

    OnboardingPage(
      illustration: SkillCardsIllustration(),
      title: "Know What You're Missing.",
      description:
          'Identify the skills employers are looking for and understand where you need to improve.',
      ),
      
    OnboardingPage(
      illustration: RoadmapIllustration(),
      title: 'Turn Goals Into Progress.',
      description:
          'Get a personalized learning roadmap that helps you develop the skills needed for your next career opportunity.',
      ),
  ];

    bool get _isLastPage => _currentPage == _pages.length - 1;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _goToPage(int index) {
    _controller.animateToPage(
      index,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

    void _onNext() {
    if (_isLastPage) {
      _finish();
    } else {
      _goToPage(_currentPage + 1);
    }
  }

  void _finish() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const DashboardScreen()),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // skip button
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.only(right: 12, top: 4),
                child: Visibility(
                  visible: !_isLastPage,
                  maintainSize: true,
                  maintainAnimation: true,
                  maintainState: true,
                  child: TextButton(
                    onPressed: () => _goToPage(_pages.length-1),
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.textMuted,
                      textStyle: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    child: const Text("Skip"),
                  ),
                ),
              ),
            ),

            // The swipeable pages
            Expanded(
              child: PageView(
                controller: _controller,
                onPageChanged: (index) => setState(() => _currentPage = index),
                children: _pages,
              ),
            ),

               // Indicator + button
            OnboardingIndicator(
              count: _pages.length,
              currentIndex: _currentPage,
            ),
            const SizedBox(height: 32),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
              child: OnboardingButton(
                label: _isLastPage ? 'Get Started' : 'Next',
                onPressed: _onNext,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
