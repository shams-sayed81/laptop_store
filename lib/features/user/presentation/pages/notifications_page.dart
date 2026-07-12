import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/design_system.dart';
import '../../../../core/widgets/custom_scaffold.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/glow_container.dart';
import '../../../../l10n/app_localizations.dart';
import '../cubit/user_cubit.dart';
import '../cubit/user_state.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  @override
  void initState() {
    super.initState();
    context.read<UserCubit>().loadUserData();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return CustomScaffold(
      safeAreaTop: true,
      appBar: CustomAppBar(
        titleText: AppLocalizations.of(context)!.notifications,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep_rounded),
            onPressed: () => context.read<UserCubit>().clearNotifications(),
          )
        ],
      ),
      body: BlocBuilder<UserCubit, UserState>(
        builder: (context, state) {
          if (state is UserLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is UserLoaded) {
            final notifications = state.notifications;

            if (notifications.isEmpty) {
              return EmptyState(
                icon: Icons.notifications_off_rounded,
                title: AppLocalizations.of(context)!.noNotifications,
                description: AppLocalizations.of(context)!.noNotificationsDescription,
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: notifications.length,
              itemBuilder: (context, index) {
                final noti = notifications[index];
                final timeStr = DateFormat('MMM dd - hh:mm a', Localizations.localeOf(context).languageCode).format(noti['time'] as DateTime);
                final isRead = noti['isRead'] as bool;

                return GestureDetector(
                  onTap: () => context.read<UserCubit>().markNotificationAsRead(noti['id'] as String),
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: GlowContainer(
                      blurRadius: isRead ? 0 : 8,
                      glowColor: isRead 
                          ? Colors.transparent 
                          : (isDark ? DesignSystem.darkPrimary.withOpacity(0.05) : DesignSystem.lightAccent.withOpacity(0.03)),
                      border: Border.all(
                        color: isRead 
                            ? (isDark ? DesignSystem.darkBorder.withOpacity(0.5) : DesignSystem.lightBorder.withOpacity(0.5))
                            : (isDark ? DesignSystem.darkPrimary.withOpacity(0.4) : DesignSystem.lightAccent.withOpacity(0.3)),
                        width: 1.2,
                      ),
                      padding: const EdgeInsets.all(16.0),
                      borderRadius: DesignSystem.borderL,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Status Dot indicator
                          Container(
                            width: 8,
                            height: 8,
                            margin: const EdgeInsets.only(top: 6, right: 12),
                            decoration: BoxDecoration(
                              color: isRead 
                                  ? Colors.transparent 
                                  : (isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent),
                              shape: BoxShape.circle,
                            ),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  noti['title'] as String,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: isRead ? FontWeight.normal : FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  noti['message'] as String,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
                                    fontSize: 12,
                                    height: 1.4,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  timeStr,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: isDark ? DesignSystem.darkTextMuted : DesignSystem.lightTextMuted,
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
