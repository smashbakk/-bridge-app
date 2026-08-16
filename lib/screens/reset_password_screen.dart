import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../constants/sizes.dart';
import '../constants/spacing.dart';
import '../constants/strings.dart';
import '../providers/auth_provider.dart';
import '../theme/colors.dart';
import '../utils/validators.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/custom_buttons.dart';
import '../widgets/custom_text_fields.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  bool _isSubmitting = false;
  bool _emailSent = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final auth = context.read<AuthProvider>();
    setState(() => _isSubmitting = true);
    final success = await auth.sendPasswordResetEmail(_emailController.text);
    if (!mounted) return;
    setState(() {
      _isSubmitting = false;
      _emailSent = success;
    });
    if (!success && auth.errorMessage != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(auth.errorMessage!)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: AppStrings.resetPassword),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: _emailSent ? _buildSuccess(context) : _buildForm(context),
        ),
      ),
    );
  }

  Widget _buildForm(BuildContext context) {
    return Form(
      key: _formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: AppSpacing.md),
          Text(
            'Enter the email associated with your account and we will send '
            'you a link to reset your password.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.lg),
          EmailTextField(
            controller: _emailController,
            validator: Validators.email,
            textInputAction: TextInputAction.done,
          ),
          const SizedBox(height: AppSpacing.lg),
          PrimaryButton(
            label: AppStrings.resetPassword,
            isLoading: _isSubmitting,
            onPressed: _submit,
          ),
          const SizedBox(height: AppSpacing.md),
          Center(
            child: AppTextButton(
              label: AppStrings.backToLogin,
              onPressed: () => Navigator.of(context).maybePop(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuccess(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: AppSpacing.xxl),
        const Icon(
          Icons.mark_email_read_outlined,
          size: AppSizes.iconXl * 1.5,
          color: AppColors.success,
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(
          AppStrings.resetLinkSent,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: AppSpacing.xl),
        PrimaryButton(
          label: AppStrings.backToLogin,
          onPressed: () => Navigator.of(context).maybePop(),
        ),
      ],
    );
  }
}
