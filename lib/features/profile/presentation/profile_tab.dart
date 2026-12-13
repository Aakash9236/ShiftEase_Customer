import 'package:customer_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../home/bloc/customer_cubits.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final auth = context.watch<AuthBloc>().state;
    final profileState = context.watch<CustomerProfileCubit>().state;
    final bookingsState = context.watch<BookingsListCubit>().state;
    final notifsState = context.watch<NotificationsCubit>().state;
    final themeMode = context.watch<ThemeCubit>().state;
    final profile = profileState.profile;

    final fullName = profile != null
        ? '${profile.firstName} ${profile.lastName ?? ''}'.trim()
        : 'Customer Account';
    final initials = fullName.isNotEmpty ? fullName[0].toUpperCase() : 'C';

    return Scaffold(
      appBar: AppBar(
        leading: AppBackButton(
          onPressed: () {
            if (Navigator.of(context).canPop()) {
              Navigator.of(context).pop();
            } else {
              context.read<CustomerNavCubit>().selectTab(0);
            }
          },
        ),
        title: const Text('My Profile'),
        actions: [
          IconButton(
            tooltip: 'Edit Profile',
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => context.push('/profile-edit'),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => context.read<CustomerProfileCubit>().load(),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.md),
              children: [
                // 1. Premium Gradient Identity Card
                StaggeredEntrance(
                  index: 0,
                  child: AppCard(
                    gradient: AppGradients.primary,
                    borderColor: Colors.transparent,
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 30,
                              backgroundColor: Colors.white.withValues(alpha: 0.22),
                              child: Text(
                                initials,
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Flexible(
                                        child: Text(
                                          fullName,
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleLarge
                                              ?.copyWith(color: Colors.white),
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      const Icon(
                                        Icons.verified_rounded,
                                        size: 18,
                                        color: Colors.white,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    auth.user?.mobileNumber ?? '+91 â€”',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: Colors.white.withValues(alpha: 0.92),
                                        ),
                                  ),
                                  if (auth.user?.email != null &&
                                      auth.user!.email!.isNotEmpty)
                                    Text(
                                      auth.user!.email!,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                            color: Colors.white.withValues(alpha: 0.85),
                                          ),
                                    ),
                                ],
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.18),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: IconButton(
                                tooltip: 'Edit Profile',
                                icon: const Icon(Icons.edit_outlined, color: Colors.white),
                                onPressed: () => context.push('/profile-edit'),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: AppSpacing.md),

                // 2. Structured Account Summary Metric Tiles
                StaggeredEntrance(
                  index: 1,
                  child: Row(
                    children: [
                      Expanded(
                        child: _ProfileStatCard(
                          icon: Icons.receipt_long_rounded,
                          label: 'Orders',
                          value: '${bookingsState.meta.total}',
                          color: c.primary,
                          onTap: () => context.read<CustomerNavCubit>().selectTab(1),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Expanded(
                        child: _ProfileStatCard(
                          icon: Icons.location_on_rounded,
                          label: 'Addresses',
                          value: '${profileState.addresses.length}',
                          color: c.secondary,
                          onTap: () => context.push('/addresses'),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Expanded(
                        child: _ProfileStatCard(
                          icon: Icons.notifications_active_rounded,
                          label: 'Unread',
                          value: '${notifsState.meta.unreadCount}',
                          color: c.accent,
                          onTap: () => context.read<CustomerNavCubit>().selectTab(2),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.lg),

                // 3. Structured Section: Account & Locations
                const SectionHeader(
                  title: 'Account & Locations',
                  icon: Icons.manage_accounts_outlined,
                ),
                const SizedBox(height: AppSpacing.xs),
                StaggeredEntrance(
                  index: 2,
                  child: AppCard(
                    padding: EdgeInsets.zero,
                    child: Column(
                      children: [
                        AppMenuTile(
                          icon: Icons.person_outline_rounded,
                          title: 'Personal Details',
                          subtitle: 'Update name, email, date of birth & gender',
                          iconColor: c.primary,
                          onTap: () => context.push('/profile-edit'),
                        ),
                        const Divider(),
                        AppMenuTile(
                          icon: Icons.location_on_outlined,
                          title: 'Saved Addresses',
                          subtitle: 'Manage home, work & pickup locations',
                          iconColor: c.secondary,
                          trailingText: '${profileState.addresses.length}',
                          trailingBadgeColor: c.secondary,
                          onTap: () => context.push('/addresses'),
                        ),
                        const Divider(),
                        AppMenuTile(
                          icon: Icons.notifications_outlined,
                          title: 'Notifications & Alerts',
                          subtitle: 'Order milestones, offers & support updates',
                          iconColor: c.accent,
                          trailingText: (notifsState.meta.unreadCount ?? 0) > 0
                              ? '${notifsState.meta.unreadCount} new'
                              : null,
                          trailingBadgeColor: c.danger,
                          onTap: () => context.push('/notifications'),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: AppSpacing.lg),

                // 4. Structured Section: Preferences & Network
                SectionHeader(
                  title: 'Preferences & Diagnostics',
                  icon: Icons.tune_rounded,
                  iconColor: c.secondary,
                ),
                const SizedBox(height: AppSpacing.xs),
                StaggeredEntrance(
                  index: 3,
                  child: AppCard(
                    padding: EdgeInsets.zero,
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.md,
                            vertical: 12,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 40,
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: c.primary.withValues(alpha: 0.11),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Icon(
                                      Icons.brightness_6_outlined,
                                      size: 20,
                                      color: c.primary,
                                    ),
                                  ),
                                  const SizedBox(width: AppSpacing.sm),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'App Appearance',
                                          style: Theme.of(context).textTheme.titleSmall,
                                        ),
                                        Text(
                                          'Choose system, light, or dark look',
                                          style: Theme.of(context).textTheme.bodySmall,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: AppSpacing.sm),
                              SizedBox(
                                width: double.infinity,
                                child: SegmentedButton<ThemeMode>(
                                  segments: const [
                                    ButtonSegment(
                                      value: ThemeMode.system,
                                      icon: Icon(Icons.auto_mode_rounded, size: 16),
                                      label: Text('Auto'),
                                    ),
                                    ButtonSegment(
                                      value: ThemeMode.light,
                                      icon: Icon(Icons.light_mode_outlined, size: 16),
                                      label: Text('Light'),
                                    ),
                                    ButtonSegment(
                                      value: ThemeMode.dark,
                                      icon: Icon(Icons.dark_mode_outlined, size: 16),
                                      label: Text('Dark'),
                                    ),
                                  ],
                                  selected: {themeMode},
                                  onSelectionChanged: (sel) => context
                                      .read<ThemeCubit>()
                                      .setThemeMode(sel.first),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Divider(),
                        AppMenuTile(
                          icon: Icons.settings_ethernet_rounded,
                          title: 'Backend Server Settings',
                          subtitle: AppEnv.activeHost,
                          iconColor: c.info,
                          onTap: () => ServerConfigSheet.show(context),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: AppSpacing.lg),

                // 5. Structured Section: Security & Session
                SectionHeader(
                  title: 'Security & Session',
                  icon: Icons.security_rounded,
                  iconColor: c.danger,
                ),
                const SizedBox(height: AppSpacing.xs),
                StaggeredEntrance(
                  index: 4,
                  child: AppCard(
                    padding: EdgeInsets.zero,
                    child: Column(
                      children: [
                        AppMenuTile(
                          icon: Icons.logout_rounded,
                          title: 'Sign Out',
                          subtitle: 'Sign out from this device cleanly',
                          iconColor: c.icon,
                          onTap: () async {
                            final ok = await AppFeedback.showConfirmDialog(
                              context,
                              title: 'Sign Out?',
                              message: 'You can sign back in anytime using mobile OTP.',
                              confirmLabel: 'Sign Out',
                            );
                            if (ok && context.mounted) {
                              await context.read<AuthBloc>().logout();
                            }
                          },
                        ),
                        const Divider(),
                        AppMenuTile(
                          icon: Icons.devices_other_rounded,
                          title: 'Sign Out All Devices',
                          subtitle: 'Revoke active login tokens everywhere',
                          iconColor: c.warning,
                          onTap: () async {
                            final ok = await AppFeedback.showConfirmDialog(
                              context,
                              title: 'Sign Out All Devices?',
                              message:
                                  'This revokes all active login sessions across devices.',
                              confirmLabel: 'Revoke All',
                              isDanger: true,
                            );
                            if (ok && context.mounted) {
                              await context
                                  .read<AuthBloc>()
                                  .logout(allDevices: true);
                            }
                          },
                        ),
                        const Divider(),
                        AppMenuTile(
                          icon: Icons.delete_forever_outlined,
                          title: 'Deactivate Account',
                          subtitle: 'Disable account access immediately',
                          iconColor: c.danger,
                          titleColor: c.danger,
                          onTap: () async {
                            final ok = await AppFeedback.showConfirmDialog(
                              context,
                              title: 'Deactivate Account?',
                              message:
                                  'Your account will become inactive and signed out immediately.',
                              confirmLabel: 'Deactivate',
                              isDanger: true,
                            );
                            if (!ok || !context.mounted) return;
                            try {
                              await context
                                  .read<CoreServices>()
                                  .authRepository
                                  .deactivateAccount();
                              if (context.mounted) {
                                context.read<AuthBloc>().forceSignOut();
                              }
                            } catch (e) {
                              if (context.mounted) AppFeedback.showError(context, e);
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: AppSpacing.lg),
                Center(
                  child: Text(
                    'Service & Shift Customer â€¢ v1.0.0',
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ProfileStatCard extends StatelessWidget {
  const _ProfileStatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 18, color: color),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
