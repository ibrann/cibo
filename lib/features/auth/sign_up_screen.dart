import 'package:flutter/material.dart';

import '../../core/router/app_routes.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/cibo_primary_button.dart';
import '../../core/widgets/cibo_text_field.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController(text: 'Dea Ananda');
  final _emailController = TextEditingController(text: 'deaananda@trailmail.id');
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleCreateAccount() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final state = AppScope.of(context);
    state.updateUser(
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
    );
    Navigator.of(context).pushNamed(AppRoutes.otp);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CiboBackButton(onTap: () => Navigator.of(context).pop()),
                const SizedBox(height: 26),
                Text(
                  'Join the Expedition',
                  style: AppTextStyles.display(28, weight: FontWeight.w700),
                ),
                const SizedBox(height: 10),
                Text(
                  'Create your CIBO & Semut Hitam account to book tactical gear and basecamp passes.',
                  style: AppTextStyles.body(
                    14.5,
                    color: AppColors.textSecondary,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 28),
                CiboTextField(
                  label: 'Full Name',
                  controller: _nameController,
                  hintText: 'Your full name',
                  validator: (val) {
                    if (val == null || val.trim().length < 2) {
                      return 'Please enter your full name';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 18),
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
                  hintText: 'Create strong password (min. 8 chars)',
                  obscureText: _obscurePassword,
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
                    if (val == null || val.length < 8) {
                      return 'Password must be at least 8 characters';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                Text(
                  "By creating an account, you agree to CIBO's Field Rental Terms & Gear Care Policy.",
                  style: AppTextStyles.body(
                    12,
                    color: AppColors.textMuted,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 22),
                CiboPrimaryButton(
                  label: 'Create Account',
                  onPressed: _handleCreateAccount,
                ),
                const SizedBox(height: 92),
                Center(
                  child: Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        'Already have an account? ',
                        style: AppTextStyles.body(
                          14,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => Navigator.of(context).pop(),
                        child: Text(
                          'Sign In',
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
