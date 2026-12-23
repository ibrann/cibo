import 'package:flutter/material.dart';

import '../../core/router/app_routes.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/cibo_logo.dart';
import '../../core/widgets/cibo_primary_button.dart';
import '../../core/widgets/cibo_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController(text: 'deaananda@trailmail.id');
  final _passwordController = TextEditingController(text: 'expedition2026');
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleSignIn() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final state = AppScope.of(context);
    state.updateUser(email: _emailController.text.trim());
    Navigator.of(context).pushReplacementNamed(AppRoutes.main);
  }

  void _showForgotPasswordSheet() {
    final resetController = TextEditingController(text: _emailController.text);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.canvas,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
            24,
            24,
            24,
            MediaQuery.of(ctx).viewInsets.bottom + 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Reset Password',
                style: AppTextStyles.display(22),
              ),
              const SizedBox(height: 8),
              Text(
                'We will send a 4-digit recovery code to your registered trail email.',
                style: AppTextStyles.body(14, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 18),
              CiboTextField(
                label: 'Email Address',
                controller: resetController,
                hintText: 'you@trailmail.id',
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 20),
              CiboPrimaryButton(
                label: 'Send Recovery Code',
                onPressed: () {
                  Navigator.of(ctx).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Recovery code sent to your email.'),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 18),
                Row(
                  children: [
                    const CiboLogo(size: 38, darkSurface: false),
                    const SizedBox(width: 10),
                    Text(
                      'CIBO & SEMUT HITAM',
                      style: AppTextStyles.label(
                        11.5,
                        weight: FontWeight.w700,
                        color: AppColors.textSecondary,
                        letterSpacing: 1.0,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                Text(
                  'Sign In to Basecamp',
                  style: AppTextStyles.display(28, weight: FontWeight.w700),
                ),
                const SizedBox(height: 10),
                Text(
                  'Access your active gear rentals, trail kits, and Bandung outpost schedules.',
                  style: AppTextStyles.body(
                    14.5,
                    color: AppColors.textSecondary,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 28),
                CiboTextField(
                  label: 'Email Address',
                  controller: _emailController,
                  hintText: 'name@trailmail.id',
                  keyboardType: TextInputType.emailAddress,
                  validator: (val) {
                    if (val == null || !val.contains('@')) {
                      return 'Enter a valid email address';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 18),
                CiboTextField(
                  label: 'Password',
                  controller: _passwordController,
                  hintText: 'Enter your password',
                  obscureText: _obscurePassword,
                  trailingLabel: GestureDetector(
                    onTap: _showForgotPasswordSheet,
                    child: Text(
                      'Forgot Password?',
                      style: AppTextStyles.body(
                        12,
                        weight: FontWeight.w600,
                        color: AppColors.primaryOrange,
                      ),
                    ),
                  ),
                  suffixIcon: IconButton(
                    onPressed: () =>
                        setState(() => _obscurePassword = !_obscurePassword),
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      size: 20,
                      color: AppColors.textMuted,
                    ),
                  ),
                  validator: (val) {
                    if (val == null || val.length < 6) {
                      return 'Minimum 6 characters required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                CiboPrimaryButton(
                  label: 'Sign In',
                  onPressed: _handleSignIn,
                ),
                const SizedBox(height: 26),
                Row(
                  children: [
                    const Expanded(child: Divider(color: AppColors.border)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      child: Text(
                        'OR CONTINUE WITH',
                        style: AppTextStyles.label(
                          10.5,
                          weight: FontWeight.w600,
                          color: AppColors.textMuted,
                          letterSpacing: 0.9,
                        ),
                      ),
                    ),
                    const Expanded(child: Divider(color: AppColors.border)),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _SocialButton(
                      label: 'G',
                      isApple: false,
                      onTap: _handleSignIn,
                    ),
                    const SizedBox(width: 14),
                    _SocialButton(
                      label: '',
                      isApple: true,
                      onTap: _handleSignIn,
                    ),
                  ],
                ),
                const SizedBox(height: 64),
                Center(
                  child: Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        'New to CIBO? ',
                        style: AppTextStyles.body(
                          14,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      GestureDetector(
                        onTap: () =>
                            Navigator.of(context).pushNamed(AppRoutes.signUp),
                        child: Text(
                          'Create Account',
                          style: AppTextStyles.body(
                            14,
                            weight: FontWeight.w700,
                            color: AppColors.primaryOrange,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({
    required this.label,
    required this.isApple,
    required this.onTap,
  });

  final String label;
  final bool isApple;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          width: 72,
          height: 54,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.border),
          ),
          child: Center(
            child: isApple
                ? const Icon(
                    Icons.apple_rounded,
                    size: 24,
                    color: AppColors.obsidian,
                  )
                : Text(
                    label,
                    style: AppTextStyles.display(
                      20,
                      weight: FontWeight.w700,
                      color: AppColors.obsidian,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
