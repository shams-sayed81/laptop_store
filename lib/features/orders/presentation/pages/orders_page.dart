import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/design_system.dart';
import '../../../../core/widgets/custom_scaffold.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/glow_container.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/price_widget.dart';
import '../../../../core/mock/mock_database.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../reviews/presentation/widgets/pending_reviews_section.dart';
import '../../../reviews/presentation/widgets/review_status_badge.dart';
import '../../../reviews/domain/entities/user_review.dart';
import '../cubit/order_cubit.dart';
import '../cubit/order_state.dart';

class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
  @override
  void initState() {
    super.initState();
    context.read<OrderCubit>().loadOrderHistory();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return CustomScaffold(
      safeAreaTop: true,
      appBar: CustomAppBar(titleText: AppLocalizations.of(context)!.orderHistory),
      body: BlocBuilder<OrderCubit, OrderState>(
        builder: (context, state) {
          if (state is OrderLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is OrderHistoryLoaded) {
            final orders = state.orders;

            if (orders.isEmpty) {
              return EmptyState(
                icon: Icons.receipt_long_rounded,
                title: AppLocalizations.of(context)!.noOrdersFound,
                description: AppLocalizations.of(context)!.noOrdersDescription,
                actionText: AppLocalizations.of(context)!.browseLaptops,
                onActionPressed: () => context.go('/'),
              );
            }

            return ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
                const PendingReviewsSection(),
                const SizedBox(height: 12),
                ...orders.map((order) {
                  final dateStr = DateFormat('MMM dd, yyyy - hh:mm a', Localizations.localeOf(context).languageCode).format(order.createdAt);
                  
                  // Choose status chip decoration
                  Color statusColor = DesignSystem.warning;
                  if (order.status == 'Delivered') {
                    statusColor = DesignSystem.success;
                  } else if (order.status == 'Pending') {
                    statusColor = isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent;
                  }

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: GlowContainer(
                      blurRadius: 8,
                      glowColor: isDark ? DesignSystem.darkPrimary.withOpacity(0.02) : Colors.black.withOpacity(0.01),
                      borderRadius: DesignSystem.borderL,
                      child: InkWell(
                        onTap: () async {
                          await context.push('/order/${order.id}');
                          setState(() {});
                        },
                        borderRadius: DesignSystem.borderL,
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    order.id,
                                    style: theme.textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: statusColor.withOpacity(0.12),
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(color: statusColor, width: 1),
                                    ),
                                    child: Text(
                                      _getLocalizedStatus(context, order.status),
                                      style: TextStyle(
                                        color: statusColor,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                dateStr,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: isDark ? DesignSystem.darkTextMuted : DesignSystem.lightTextMuted,
                                ),
                              ),
                              const SizedBox(height: 12),
                              // Display the items inside the order with review badges if delivered
                              ...order.items.map((item) {
                                final key = '${order.id}:${item.id}';
                                final isReviewed = MockDatabase.reviewedOrderItems.contains(key);
                                final isEdited = MockDatabase.userReviews.any((r) => r.orderId == order.id && r.itemId == item.id && r.status == ReviewEditStatus.reviewEdited);
                                
                                ReviewItemStatus reviewStatus = ReviewItemStatus.waitingForReview;
                                if (isReviewed) {
                                  reviewStatus = isEdited ? ReviewItemStatus.reviewEdited : ReviewItemStatus.reviewed;
                                }

                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 8.0),
                                  child: Row(
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(6),
                                        child: Image.network(
                                          item.laptop.imageUrl,
                                          width: 36,
                                          height: 36,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Text(
                                          item.laptop.name,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                                        ),
                                      ),
                                      if (order.status == 'Delivered') ...[
                                        const SizedBox(width: 8),
                                        ReviewStatusBadge(status: reviewStatus),
                                      ],
                                    ],
                                  ),
                                );
                              }).toList(),
                              const SizedBox(height: 8),
                              const Divider(height: 1),
                              const SizedBox(height: 12),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                   Text(
                                    AppLocalizations.of(context)!.itemsCount(order.items.fold<int>(0, (sum, i) => sum + i.quantity)),
                                    style: TextStyle(
                                      color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
                                      fontSize: 13,
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      Text(
                                        "${AppLocalizations.of(context)!.total}: ",
                                        style: TextStyle(
                                          color: isDark ? DesignSystem.darkTextMuted : DesignSystem.lightTextMuted,
                                          fontSize: 12,
                                        ),
                                      ),
                                      PriceWidget(price: order.total, fontSize: 15),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ],
            );
          } else if (state is OrderError) {
            return Center(child: Text(AppLocalizations.of(context)!.errorMessage(state.message)));
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  String _getLocalizedStatus(BuildContext context, String status) {
    final l10n = AppLocalizations.of(context)!;
    switch (status.toLowerCase()) {
      case 'delivered':
        return l10n.orderStatusDelivered;
      case 'pending':
        return l10n.orderStatusPending;
      case 'processing':
        return l10n.orderStatusProcessing;
      case 'shipped':
        return l10n.orderStatusShipped;
      case 'cancelled':
        return l10n.orderStatusCancelled;
      default:
        return status;
    }
  }
}
