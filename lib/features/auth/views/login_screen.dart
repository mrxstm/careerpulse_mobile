import 'package:careerpulse_mobile/core/theme/app_colors.dart';
import 'package:careerpulse_mobile/features/auth/views/signup_screen.dart';
import 'package:careerpulse_mobile/features/auth/widgets/auth_background.dart';
import 'package:careerpulse_mobile/features/auth/widgets/auth_button.dart';
import 'package:careerpulse_mobile/features/auth/widgets/auth_footer_link.dart';
import 'package:careerpulse_mobile/features/auth/widgets/auth_text_field.dart';
import 'package:careerpulse_mobile/features/navigation/main_navigation.dart';
import 'package:material_ui/material_ui.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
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

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const MainNavigation()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AuthBackground(
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            // Logo + app name
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'CareerPulse',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -1,
                  ),
                ),
                const SizedBox(width: 12),
                Image.asset(
                  'assets/images/careerpulse_logo.png',
                  width: 50,
                  height: 50,
                ),
              ],
            ),

            const SizedBox(height: 40),

            // Heading
            const Text(
              'Login',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 32,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Enter your credentials to access \ncareer pulse.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textMuted,
                fontSize: 16,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 32),

            // Form fields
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

            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.secondary,
                  textStyle: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                child: const Text('Forgot password?'),
              ),
            ),

            const SizedBox(height: 16),
            AuthButton(label: 'Sign In', onPressed: _submit),

            const SizedBox(height: 48),
            AuthFooterLink(
              prompt: "Don't have an account?",
              linkText: 'Sign Up',
              onTap: () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const SignupScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
