import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../constants/spacing.dart';
import '../constants/strings.dart';
import '../providers/auth_provider.dart';
import '../utils/validators.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/custom_buttons.dart';
import '../widgets/custom_text_fields.dart';

class EmailSignUpScreen extends StatefulWidget {
  const EmailSignUpScreen({super.key});

  @override
  State<EmailSignUpScreen> createState() => _EmailSignUpScreenState();
}

class _EmailSignUpScreenState extends State<EmailSignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final auth = context.read<AuthProvider>();
    setState(() => _isSubmitting = true);
    final success = await auth.signUpWithEmail(
      email: _emailController.text,
      password: _passwordController.text,
    );
    if (!mounted) return;
    setState(() => _isSubmitting = false);
    if (success) {
      Navigator.of(context).pushNamedAndRemoveUntil('/main', (route) => false);
    } else if (auth.errorMessage != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(auth.errorMessage!)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: AppStrings.createAccount),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: AppSpacing.md),
                EmailTextField(
                  controller: _emailController,
                  validator: Validators.email,
                ),
                const SizedBox(height: AppSpacing.md),
                PasswordTextField(
                  controller: _passwordController,
                  validator: Validators.password,
                ),
                const SizedBox(height: AppSpacing.md),
                PasswordTextField(
                  controller: _confirmPasswordController,
                  label: AppStrings.confirmPassword,
                  textInputAction: TextInputAction.done,
                  validator: Validators.confirmPassword(
                    () => _passwordController.text,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                PrimaryButton(
                  label: AppStrings.createAccount,
                  isLoading: _isSubmitting,
                  onPressed: _submit,
                ),
                const SizedBox(height: AppSpacing.md),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      AppStrings.alreadyHaveAccount,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    AppTextButton(
                      label: AppStrings.signIn,
                      onPressed: () =>
                          Navigator.of(context)
                              .pushReplacementNamed('/email-signin'),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                Center(
                  child: AppTextButton(
                    label: AppStrings.backToOptions,
                    onPressed: () =>
                        Navigator.of(context)
                            .pushNamedAndRemoveUntil('/auth', (route) => false),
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
