import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/design_system.dart';
import '../../../../core/widgets/custom_scaffold.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/glow_container.dart';
import '../../../authentication/presentation/cubit/auth_cubit.dart';
import '../../../../l10n/app_localizations.dart';
import '../cubit/user_cubit.dart';
import '../cubit/user_state.dart';
import '../../../authentication/domain/entities/user.dart';
import '../../../reviews/presentation/widgets/pending_reviews_section.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  void initState() {
    super.initState();
    context.read<UserCubit>().loadUserData();
  }

  void _onLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          title: Text(AppLocalizations.of(context)!.logout),
          content: Text(AppLocalizations.of(context)!.logoutDialogMessage),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogCtx).pop(),
              child: Text(AppLocalizations.of(context)!.cancel),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(dialogCtx).pop();
                context.read<AuthCubit>().logout().then((_) {
                  context.go('/login');
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: DesignSystem.error,
                foregroundColor: Colors.white,
              ),
              child: Text(AppLocalizations.of(context)!.logout),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return CustomScaffold(
      safeAreaTop: true,
      safeAreaBottom: false,
      appBar: CustomAppBar(
        titleText: AppLocalizations.of(context)!.accountProfile,
        showBackButton: false,
      ),
      body: BlocBuilder<UserCubit, UserState>(
        builder: (context, state) {
          if (state is UserLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is UserLoaded) {
            final user = state.profile;

            return ListView(
              padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 96.0), // Padding to clear bottom nav
              children: [
                // Header profile card
                GlowContainer(
                  blurRadius: 10,
                  glowColor: isDark ? DesignSystem.darkPrimary.withOpacity(0.04) : Colors.black.withOpacity(0.01),
                  padding: const EdgeInsets.all(20),
                  borderRadius: DesignSystem.borderL,
                  child: Row(
                    children: [
                      Container(
                        width: 70,
                        height: 70,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
                            width: 2,
                          ),
                          image: DecorationImage(
                            image: NetworkImage(user.avatarUrl),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              user.name,
                              style: theme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              user.email,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: (user.role == UserRole.admin)
                                    ? DesignSystem.error.withOpacity(0.15)
                                    : (user.role == UserRole.seller)
                                        ? DesignSystem.success.withOpacity(0.15)
                                        : (isDark ? DesignSystem.darkPrimary.withOpacity(0.15) : DesignSystem.lightAccent.withOpacity(0.15)),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                user.role.name.toUpperCase(),
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: (user.role == UserRole.admin)
                                      ? DesignSystem.error
                                      : (user.role == UserRole.seller)
                                          ? DesignSystem.success
                                          : (isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Interactive Role Switcher Card
                GlowContainer(
                  blurRadius: 10,
                  glowColor: isDark ? DesignSystem.darkPrimary.withOpacity(0.04) : Colors.black.withOpacity(0.01),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  borderRadius: DesignSystem.borderL,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.supervised_user_circle_outlined, color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent),
                          const SizedBox(width: 12),
                          Text(
                            'Switch Account Role',
                            style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      DropdownButton<UserRole>(
                        value: user.role,
                        dropdownColor: isDark ? DesignSystem.darkCard : Colors.white,
                        underline: const SizedBox(),
                        icon: Icon(Icons.keyboard_arrow_down_rounded, color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent),
                        style: TextStyle(
                          color: isDark ? Colors.white : Colors.black,
                          fontWeight: FontWeight.w600,
                        ),
                        items: UserRole.values.map((UserRole r) {
                          return DropdownMenuItem<UserRole>(
                            value: r,
                            child: Text(r.name.substring(0, 1).toUpperCase() + r.name.substring(1)),
                          );
                        }).toList(),
                        onChanged: (newRole) {
                          if (newRole != null) {
                            context.read<UserCubit>().updateRole(newRole);
                          }
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Pending Reviews Section
                const PendingReviewsSection(),

                // Account settings categories list
                Text(
                  AppLocalizations.of(context)!.settingsMenu,
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                _buildMenuSection(context, isDark, [
                  _buildMenuItem(context, AppLocalizations.of(context)!.editProfile, Icons.person_outline_rounded, () => context.push('/edit-profile'), isDark),
                  _buildMenuItem(context, AppLocalizations.of(context)!.myOrders, Icons.receipt_long_outlined, () => context.push('/orders'), isDark),
                  _buildMenuItem(context, AppLocalizations.of(context)!.loyaltyRewards, Icons.stars_outlined, () => context.push('/rewards'), isDark),
                  _buildMenuItem(context, AppLocalizations.of(context)!.appSettings, Icons.settings_outlined, () => context.push('/settings'), isDark),
                  if (user.role == UserRole.admin)
                    _buildMenuItem(context, 'Admin Console', Icons.admin_panel_settings_outlined, () => context.push('/admin'), isDark),
                  if (user.role == UserRole.seller || user.role == UserRole.admin)
                    _buildMenuItem(context, 'Seller Portal', Icons.storefront_outlined, () => context.push('/seller'), isDark),
                ]),
                const SizedBox(height: 20),

                Text(
                  AppLocalizations.of(context)!.supportAndInfo,
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                _buildMenuSection(context, isDark, [
                  _buildMenuItem(context, AppLocalizations.of(context)!.helpCenter, Icons.help_outline_rounded, () => context.push('/help'), isDark),
                  _buildMenuItem(context, AppLocalizations.of(context)!.aboutApp, Icons.info_outline_rounded, () => context.push('/about'), isDark),
                ]),
                const SizedBox(height: 32),

                // Logout button
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: OutlinedButton.icon(
                    onPressed: () => _onLogout(context),
                    icon: const Icon(Icons.logout_rounded, color: DesignSystem.error, size: 18),
                    label: Text(AppLocalizations.of(context)!.logout, style: const TextStyle(color: DesignSystem.error)),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: DesignSystem.error, width: 1.5),
                    ),
                  ),
                )
              ],
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildMenuSection(BuildContext context, bool isDark, List<Widget> children) {
    final List<Widget> items = [];
    for (int i = 0; i < children.length; i++) {
      items.add(children[i]);
      if (i < children.length - 1) {
        items.add(
          Divider(
            height: 1,
            thickness: 1,
            color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder,
          ),
        );
      }
    }

    return Container(
      decoration: BoxDecoration(
        color: isDark ? DesignSystem.darkSurface : Colors.white,
        borderRadius: DesignSystem.borderL,
        border: Border.all(color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: items,
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context,
    String label,
    IconData icon,
    VoidCallback onTap,
    bool isDark,
  ) {
    return ListTile(
      leading: Icon(icon, color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent),
      title: Text(
        label,
        style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
      ),
      trailing: Icon(
        Icons.chevron_right_rounded,
        color: isDark ? DesignSystem.darkTextMuted : DesignSystem.lightTextMuted,
      ),
      onTap: onTap,
    );
  }
}
