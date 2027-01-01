import 'package:careerpulse_mobile/core/theme/app_colors.dart';
import 'package:careerpulse_mobile/features/auth/views/login_screen.dart';
import 'package:careerpulse_mobile/features/auth/widgets/auth_background.dart';
import 'package:careerpulse_mobile/features/auth/widgets/auth_button.dart';
import 'package:careerpulse_mobile/features/auth/widgets/auth_footer_link.dart';
import 'package:careerpulse_mobile/features/auth/widgets/auth_text_field.dart';
import 'package:careerpulse_mobile/features/navigation/main_navigation.dart';
import 'package:material_ui/material_ui.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String? _validateEmail(String? value) {
    if (value == null || !value.contains('@')) return 'Enter a valid email';
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.length < 6) return 'At least 6 characters';
    return null;
  }

  void _goToMain() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const MainNavigation()),
    );
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    _goToMain();
  }

  @override
  Widget build(BuildContext context) {
    return AuthBackground(
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            // Logo
            Image.asset(
              'assets/images/careerpulse_logo.png',
              width: 80,
              height: 80,
            ),
            const SizedBox(height: 24),
            const Text(
              'Join CareerPulse',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 32,
                fontWeight: FontWeight.w800,
                letterSpacing: -1,
              ),
            ),

            const SizedBox(height: 40),

            AuthTextField(
              label: 'Email',
              hint: 'name@example.com',
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              validator: _validateEmail,
            ),
            const SizedBox(height: 20),
            AuthTextField(
              label: 'Password',
              hint: '••••••••',
              controller: _passwordController,
              isPassword: true,
              textInputAction: TextInputAction.done,
              validator: _validatePassword,
            ),

            const SizedBox(height: 28),
            AuthButton(label: 'Create Account', onPressed: _submit),

            const SizedBox(height: 32),
            const _OrDivider(),
            const SizedBox(height: 32),

            _GoogleButton(
              onPressed: () {},
            ),

            const SizedBox(height: 32),
            AuthFooterLink(
              prompt: 'Already have an account?',
              linkText: 'Log in',
              onTap: () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OrDivider extends StatelessWidget {
  const _OrDivider();

  @override
  Widget build(BuildContext context) {
    const line = Expanded(
      child: Divider(color: AppColors.border, thickness: 1),
    );

    return const Row(
      children: [
        line,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'OR',
            style: TextStyle(
              color: AppColors.textMuted,
              fontSize: 13,
              letterSpacing: 1.5,
            ),
          ),
        ),
        line,
      ],
    );
  }
}

class _GoogleButton extends StatelessWidget {
  const _GoogleButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 275),
        child: SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton(
            onPressed: onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppColors.onPrimary,
              elevation: 0,
              shape: const StadiumBorder(),
              textStyle: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/google.png',
                  width: 19,
                  height: 19,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.g_mobiledata, size: 24),
                ),
                const SizedBox(width: 12),
                const Text('Sign up with Google'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
