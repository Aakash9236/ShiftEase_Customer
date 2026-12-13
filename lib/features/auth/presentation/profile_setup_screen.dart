import 'package:customer_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../profile/data/customer_profile_repository.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameCtrl = TextEditingController();
  final _lastNameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _dobCtrl = TextEditingController();
  String? _gender;
  bool _saving = false;

  @override
  void dispose() {
    _firstNameCtrl.dispose();
    _lastNameCtrl.dispose();
    _emailCtrl.dispose();
    _dobCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false) || _saving) return;
    setState(() => _saving = true);
    try {
      final profileRepo = context.read<CustomerProfileRepository>();
      final authRepo = context.read<CoreServices>().authRepository;
      final authBloc = context.read<AuthBloc>();

      await profileRepo.saveProfile(
        firstName: _firstNameCtrl.text,
        lastName: _lastNameCtrl.text,
        dateOfBirth: _dobCtrl.text,
        gender: _gender,
      );
      if (_emailCtrl.text.trim().isNotEmpty) {
        await authRepo.updateEmail(_emailCtrl.text);
      }
      await authBloc.refreshMe();
      if (!mounted) return;
      context.go('/home');
    } catch (e) {
      if (mounted) AppFeedback.showError(context, e);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: AppBackButton(
          onPressed: () {
            context.read<AuthBloc>().completeOnboarding();
            context.go('/home');
          },
        ),
        title: const Text('Complete Your Profile'),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    StaggeredEntrance(
                      index: 0,
                      child: AppCard(
                        gradient: AppGradients.primary,
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.18),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: const Icon(
                                Icons.person_add_alt_1_rounded,
                                color: Colors.white,
                                size: 28,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Tell us about yourself',
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleLarge
                                        ?.copyWith(color: Colors.white),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'This helps partners verify and reach you smoothly.',
                                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                          color: Colors.white.withValues(alpha: 0.9),
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    StaggeredEntrance(
                      index: 1,
                      child: AppCard(
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        child: Column(
                          children: [
                            AppTextField(
                              controller: _firstNameCtrl,
                              label: 'First Name',
                              prefixIcon: Icons.person_outline,
                              validator: (v) => AppValidators.requiredText(
                                v,
                                label: 'First name',
                                minLength: 2,
                                maxLength: 50,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.md),
                            AppTextField(
                              controller: _lastNameCtrl,
                              label: 'Last Name (Optional)',
                              prefixIcon: Icons.person_outline,
                            ),
                            const SizedBox(height: AppSpacing.md),
                            AppTextField(
                              controller: _emailCtrl,
                              label: 'Email Address (Optional)',
                              prefixIcon: Icons.email_outlined,
                              keyboardType: TextInputType.emailAddress,
                              validator: AppValidators.emailOptional,
                            ),
                            const SizedBox(height: AppSpacing.md),
                            AppTextField(
                              controller: _dobCtrl,
                              label: 'Date of Birth (Optional)',
                              hint: 'YYYY-MM-DD',
                              prefixIcon: Icons.cake_outlined,
                              validator: (v) =>
                                  AppValidators.isoDate(v, label: 'Date of birth'),
                            ),
                            const SizedBox(height: AppSpacing.md),
                            DropdownButtonFormField<String>(
                              initialValue: _gender,
                              decoration: const InputDecoration(
                                labelText: 'Gender (Optional)',
                                prefixIcon: Icon(Icons.wc_outlined, size: 20),
                              ),
                              items: const [
                                DropdownMenuItem(value: 'MALE', child: Text('Male')),
                                DropdownMenuItem(value: 'FEMALE', child: Text('Female')),
                                DropdownMenuItem(value: 'OTHER', child: Text('Other')),
                              ],
                              onChanged: (v) => setState(() => _gender = v),
                            ),
                            const SizedBox(height: AppSpacing.xl),
                            AppButton(
                              label: 'Save & Continue',
                              icon: Icons.check_circle_outline_rounded,
                              isLoading: _saving,
                              onPressed: _save,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Center(
                      child: TextButton(
                        onPressed: _saving
                            ? null
                            : () {
                                context.read<AuthBloc>().completeOnboarding();
                                context.go('/home');
                              },
                        child: const Text('Skip for now'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
