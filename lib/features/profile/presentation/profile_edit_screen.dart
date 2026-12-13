import 'package:customer_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../home/bloc/customer_cubits.dart';
import '../data/customer_profile_repository.dart';

class ProfileEditScreen extends StatefulWidget {
  const ProfileEditScreen({super.key});

  @override
  State<ProfileEditScreen> createState() => _ProfileEditScreenState();
}

class _ProfileEditScreenState extends State<ProfileEditScreen> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameCtrl = TextEditingController();
  final _lastNameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _dobCtrl = TextEditingController();
  String? _gender;
  bool _initialized = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) context.read<CustomerProfileCubit>().load();
    });
  }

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
      final profCubit = context.read<CustomerProfileCubit>();

      await profileRepo.saveProfile(
        firstName: _firstNameCtrl.text,
        lastName: _lastNameCtrl.text,
        dateOfBirth: _dobCtrl.text,
        gender: _gender,
      );
      if (_emailCtrl.text.trim().isNotEmpty) {
        await authRepo.updateEmail(_emailCtrl.text);
      }
      await profCubit.load();
      await authBloc.refreshMe();
      if (!mounted) return;
      AppFeedback.showSuccess(context, 'Profile updated.');
      context.pop();
    } catch (e) {
      if (mounted) AppFeedback.showError(context, e);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthBloc>().state.user;
    final profileState = context.watch<CustomerProfileCubit>().state;

    if (!_initialized && !profileState.loading) {
      _initialized = true;
      final p = profileState.profile;
      _firstNameCtrl.text = p?.firstName ?? '';
      _lastNameCtrl.text = p?.lastName ?? '';
      _dobCtrl.text = p?.dateOfBirth ?? '';
      _gender = p?.gender;
      _emailCtrl.text = user?.email ?? '';
    }

    return Scaffold(
      appBar: AppBar(
        leading: AppBackButton(fallbackRouteCallback: () => context.go('/home')),
        title: const Text('Edit Profile'),
      ),
      body: profileState.loading
          ? const LoadingShimmerList(itemCount: 3)
          : profileState.error != null && profileState.profile == null
              ? ErrorRetryView(
                  error: profileState.error!,
                  onRetry: () => context.read<CustomerProfileCubit>().load(),
                )
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 480),
                      child: AppCard(
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        child: Form(
                          key: _formKey,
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
                                label: 'Last Name',
                                prefixIcon: Icons.person_outline,
                              ),
                              const SizedBox(height: AppSpacing.md),
                              AppTextField(
                                controller: _emailCtrl,
                                label: 'Email Address',
                                prefixIcon: Icons.email_outlined,
                                validator: AppValidators.emailOptional,
                              ),
                              const SizedBox(height: AppSpacing.md),
                              AppTextField(
                                controller: _dobCtrl,
                                label: 'Date of Birth',
                                hint: 'YYYY-MM-DD',
                                prefixIcon: Icons.cake_outlined,
                                validator: (v) => AppValidators.isoDate(
                                  v,
                                  label: 'Date of birth',
                                ),
                              ),
                              const SizedBox(height: AppSpacing.md),
                              DropdownButtonFormField<String>(
                                initialValue: _gender,
                                decoration: const InputDecoration(
                                  labelText: 'Gender',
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
                                label: 'Save Changes',
                                icon: Icons.save_outlined,
                                isLoading: _saving,
                                onPressed: _save,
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
